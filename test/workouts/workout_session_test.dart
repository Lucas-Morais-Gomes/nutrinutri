import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nutrinutri/core/db/app_database.dart';
import 'package:nutrinutri/features/workouts/data/workout_repository.dart';
import 'package:nutrinutri/features/workouts/data/workout_session_repository.dart';
import 'package:nutrinutri/features/workouts/domain/workout_plan.dart';
import 'package:nutrinutri/features/workouts/domain/workout_session.dart';

WorkoutPlan seedPlan() {
  return const WorkoutPlan(
    id: 'ficha-b',
    title: 'Ficha B',
    weekdays: {1},
    exercises: [
      WorkoutExercise(
        id: 'remada',
        name: 'Remada alta',
        sets: [
          WorkoutSetPrescription(reps: 12, weightKg: 10),
          WorkoutSetPrescription(reps: 10, weightKg: 12.5),
        ],
      ),
    ],
  );
}

void main() {
  group('domínio', () {
    test('elapsedFor usa relógio de parede', () {
      expect(
        elapsedFor(
          DateTime(2026, 12, 10, 10, 1, 2),
          DateTime(2026, 12, 10, 10),
        ),
        const Duration(minutes: 1, seconds: 2),
      );
    });

    test('restRemaining nunca fica negativo', () {
      expect(
        restRemaining(
          DateTime(2026, 12, 10, 10, 2),
          DateTime(2026, 12, 10, 10, 1),
        ),
        Duration.zero,
      );
    });

    test('calorias usam MET x peso x horas', () {
      expect(
        estimateWorkoutCalories(
          met: 5,
          weightKg: 80,
          duration: const Duration(hours: 1),
        ),
        400,
      );
    });

    test('sessão acima de 12h deve ser abandonada', () {
      expect(
        shouldAbandon(DateTime(2026, 12, 10, 13), DateTime(2026, 12, 10)),
        isTrue,
      );
      expect(
        shouldAbandon(DateTime(2026, 12, 10, 11), DateTime(2026, 12, 10)),
        isFalse,
      );
    });
  });

  group('repositório', () {
    late AppDatabase db;
    late WorkoutRepository plans;
    late WorkoutSessionRepository repo;

    setUp(() async {
      db = AppDatabase.forTesting(NativeDatabase.memory());
      plans = WorkoutRepository(db);
      repo = WorkoutSessionRepository(db);
      await plans.importSeed([seedPlan()]);
    });

    tearDown(() => db.close());

    test('inicia, grava série, desmarca e finaliza', () async {
      final session = await repo.start('ficha-b', DateTime(2026, 12, 10, 10));
      await repo.completeSet(
        session.id,
        'ficha-b::remada',
        0,
        reps: 12,
        kg: 12.5,
        now: DateTime(2026, 12, 10, 10, 1),
      );

      final records = await repo.records(session.id);
      expect(records, hasLength(1));
      expect(records.single.weightKg, 12.5);

      final setRow = await (db.select(
        db.workoutExerciseSets,
      )..where((r) => r.id.equals('ficha-b::remada::0'))).getSingle();
      expect(setRow.lastWeightKg, 12.5);

      await repo.uncompleteSet(session.id, 'ficha-b::remada', 0);
      expect(await repo.records(session.id), isEmpty);

      await repo.finish(session.id, DateTime(2026, 12, 10, 11));
      expect(await repo.active(), isNull);
      expect(await repo.lastStatus('ficha-b'), WorkoutSessionStatus.completed);
    });

    test('não permite duas sessões ativas', () async {
      await repo.start('ficha-b', DateTime(2026, 12, 10, 10));
      expect(
        () => repo.start('ficha-b', DateTime(2026, 12, 10, 10, 5)),
        throwsStateError,
      );
    });

    test('sessão ativa acima de 12h é abandonada ao consultar', () async {
      await repo.start('ficha-b', DateTime(2026, 12, 10));

      expect(await repo.active(now: DateTime(2026, 12, 11)), isNull);
      expect(await repo.lastStatus('ficha-b'), WorkoutSessionStatus.abandoned);
    });

    test('sessão abaixo de 12h continua ativa', () async {
      final started = await repo.start('ficha-b', DateTime(2026, 12, 10));

      final current = await repo.active(now: DateTime(2026, 12, 10, 11));
      expect(current?.id, started.id);
    });

    test('concluir todos preenche apenas as séries pendentes', () async {
      final session = await repo.start('ficha-b', DateTime(2026, 12, 10, 10));
      await repo.completeSet(
        session.id,
        'ficha-b::remada',
        0,
        reps: 15,
        kg: 20,
        now: DateTime(2026, 12, 10, 10, 1),
      );

      await repo.completeAll(
        session.id,
        'ficha-b',
        now: DateTime(2026, 12, 10, 10, 2),
      );

      final records = await repo.records(session.id);
      expect(records, hasLength(2));
      expect(records.firstWhere((r) => r.setPosition == 1).weightKg, 12.5);
      expect(records.firstWhere((r) => r.setPosition == 0).weightKg, 20);
    });

    test('abandonar limpa o descanso e não marca conclusão', () async {
      final session = await repo.start('ficha-b', DateTime(2026, 12, 10, 10));
      await repo.saveRest(
        sessionId: session.id,
        exerciseId: 'ficha-b::remada',
        setPosition: 0,
        endsAt: DateTime(2026, 12, 10, 10, 1),
        channelId: 'rest_beep_vib',
      );

      await repo.abandon(session.id);

      expect(await repo.restState(session.id), isNull);
      expect(await repo.lastStatus('ficha-b'), WorkoutSessionStatus.abandoned);
    });

    test('desmarcar a série do descanso limpa o estado', () async {
      final session = await repo.start('ficha-b', DateTime(2026, 12, 10, 10));
      await repo.saveRest(
        sessionId: session.id,
        exerciseId: 'ficha-b::remada',
        setPosition: 0,
        endsAt: DateTime(2026, 12, 10, 10, 1),
        channelId: 'rest_beep_vib',
      );

      await repo.uncompleteSet(session.id, 'ficha-b::remada', 0);

      expect(await repo.restState(session.id), isNull);
    });

    test('salvar descanso substitui o anterior da sessão', () async {
      final session = await repo.start('ficha-b', DateTime(2026, 12, 10, 10));
      await repo.saveRest(
        sessionId: session.id,
        exerciseId: 'ficha-b::remada',
        setPosition: 0,
        endsAt: DateTime(2026, 12, 10, 10, 1),
        channelId: 'rest_beep_vib',
      );
      await repo.saveRest(
        sessionId: session.id,
        exerciseId: 'ficha-b::remada',
        setPosition: 1,
        endsAt: DateTime(2026, 12, 10, 10, 2),
        channelId: 'rest_bell_vib',
      );

      final rest = await repo.restState(session.id);
      expect(rest?.setPosition, 1);
      expect(rest?.channelId, 'rest_bell_vib');
    });
  });
}
