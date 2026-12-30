import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nutrinutri/core/db/app_database.dart';
import 'package:nutrinutri/core/providers.dart';
import 'package:nutrinutri/core/services/device_id_service.dart';
import 'package:nutrinutri/core/services/settings_service.dart';
import 'package:nutrinutri/features/diary/domain/diary_entry.dart';
import 'package:nutrinutri/features/workouts/application/workout_session_controller.dart';
import 'package:nutrinutri/features/workouts/data/workout_repository.dart';
import 'package:nutrinutri/features/workouts/domain/workout_plan.dart';

import 'fake_rest_notifier.dart';
import 'fakes.dart';

const seedPlan = WorkoutPlan(
  id: 'ficha-b',
  title: 'Ficha B',
  weekdays: {1},
  exercises: [
    WorkoutExercise(
      id: 'remada',
      name: 'Remada alta',
      restSeconds: 60,
      met: 5,
      sets: [
        WorkoutSetPrescription(reps: 12, weightKg: 10),
        WorkoutSetPrescription(reps: 10, weightKg: 12.5),
      ],
    ),
  ],
);

const boulderPlan = WorkoutPlan(
  id: 'boulder',
  title: 'Boulder',
  category: WorkoutCategory.calisthenics,
  weekdays: {1, 3, 5},
  exercises: [],
);

void main() {
  late AppDatabase db;
  late ProviderContainer container;
  late FakeClock clock;
  late FakeRestNotifier rest;
  late FakeDiaryWriter diary;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    await WorkoutRepository(db).importSeed([seedPlan]);
    clock = FakeClock();
    rest = FakeRestNotifier();
    diary = FakeDiaryWriter();
    container = ProviderContainer(
      overrides: [
        appDatabaseProvider.overrideWithValue(db),
        clockProvider.overrideWithValue(clock),
        restNotifierProvider.overrideWithValue(rest),
        workoutDiaryWriterProvider.overrideWithValue(diary),
        settingsServiceProvider.overrideWithValue(
          SettingsService(db, DeviceIdService(db)),
        ),
      ],
    );
  });

  tearDown(() async {
    container.dispose();
    await db.close();
  });

  WorkoutSessionController controller() =>
      container.read(workoutSessionControllerProvider.notifier);

  WorkoutSessionState state() =>
      container.read(workoutSessionControllerProvider);

  test('carrega plano, inicia sessão e calcula o tempo decorrido', () async {
    await controller().load('ficha-b');
    expect(state().plan?.title, 'Ficha B');
    expect(state().session?.planId, 'ficha-b');

    clock.value = DateTime(2026, 12, 10, 10, 0, 30);
    controller().tick(clock.value);
    expect(controller().elapsed, const Duration(seconds: 30));
  });

  test('marcar série grava registro e agenda descanso', () async {
    await controller().load('ficha-b');
    await controller().checkSet('ficha-b::remada', 0);

    expect(state().records, hasLength(1));
    expect(state().restEndsAt, DateTime(2026, 12, 10, 10, 1));
    expect(rest.scheduled.single.endsAt, DateTime(2026, 12, 10, 10, 1));
    expect(rest.scheduled.single.sound, 'beep');
  });

  test(
    'desmarcar a série que disparou o descanso cancela a notificação',
    () async {
      await controller().load('ficha-b');
      await controller().checkSet('ficha-b::remada', 0);
      await controller().uncheckSet('ficha-b::remada', 0);

      expect(state().records, isEmpty);
      expect(state().restEndsAt, isNull);
      expect(rest.cancelled, isTrue);
    },
  );

  test('marcar série funciona mesmo sem permissão de notificação', () async {
    rest.failSchedule = true;
    await controller().load('ficha-b');

    await controller().checkSet('ficha-b::remada', 0);

    expect(state().records, hasLength(1));
    expect(state().isSetDone('ficha-b::remada', 0), isTrue);
    expect(state().restEndsAt, DateTime(2026, 12, 10, 10, 1));
    expect(rest.scheduled, isEmpty);
  });

  test(
    'descartar treino funciona mesmo sem permissão de notificação',
    () async {
      await controller().load('ficha-b');
      await controller().checkSet('ficha-b::remada', 0);
      rest.failCancel = true;

      await controller().abandon();

      expect(
        await container
            .read(workoutSessionRepositoryProvider)
            .active(now: clock.value),
        isNull,
      );
    },
  );

  test('pular descanso cancela e limpa o estado', () async {
    await controller().load('ficha-b');
    await controller().checkSet('ficha-b::remada', 0);
    await controller().skipRest();

    expect(state().restEndsAt, isNull);
    expect(rest.cancelled, isTrue);
  });

  test('tick limpa o descanso e mantém o aviso na tela', () async {
    await controller().load('ficha-b');
    await controller().checkSet('ficha-b::remada', 0);

    clock.value = DateTime(2026, 12, 10, 10, 1, 1);
    controller().tick(clock.value);
    await Future<void>.delayed(const Duration(milliseconds: 50));

    expect(state().restEndsAt, isNull);
    expect(state().restRemaining, Duration.zero);
    // O aviso já disparou e fica até o usuário dispensar.
    expect(rest.cancelled, isFalse);
  });

  test('concluir exercício marca apenas as séries pendentes', () async {
    await controller().load('ficha-b');
    await controller().checkSet('ficha-b::remada', 0);
    await controller().skipRest();

    await controller().completeExercise('ficha-b::remada');

    expect(state().records, hasLength(2));
    expect(state().isSetDone('ficha-b::remada', 1), isTrue);
  });

  test('finalizar calcula calorias e cria entrada no diário uma vez', () async {
    await controller().load('ficha-b');
    clock.value = DateTime(2026, 12, 10, 11);

    await controller().finish(weightKg: 80);

    expect(diary.entries, hasLength(1));
    expect(diary.entries.single.type, EntryType.exercise);
    expect(diary.entries.single.name, 'Treino: Ficha B');
    expect(diary.entries.single.durationMinutes, 60);
    expect(diary.entries.single.metrics.values.single, 400);

    await controller().finish(weightKg: 80);
    expect(diary.entries, hasLength(1));
  });

  test(
    'sessão livre sem exercícios pode ser finalizada e vai ao diário',
    () async {
      await WorkoutRepository(db).importSeed([boulderPlan]);
      await controller().load('boulder');

      expect(state().plan?.exercises, isEmpty);
      clock.value = DateTime(2026, 12, 10, 10, 0, 30);
      await controller().finish(weightKg: 80);

      expect(diary.entries, hasLength(1));
      expect(diary.entries.single.name, 'Treino: Boulder');
      expect(diary.entries.single.type, EntryType.exercise);
      expect(diary.entries.single.durationMinutes, 1);
    },
  );

  test('abandonar limpa o descanso e encerra a sessão', () async {
    await controller().load('ficha-b');
    await controller().checkSet('ficha-b::remada', 0);

    await controller().abandon();

    expect(state().restEndsAt, isNull);
    expect(rest.cancelled, isTrue);
    expect(
      await container
          .read(workoutSessionRepositoryProvider)
          .active(now: clock.value),
      isNull,
    );
  });
}
