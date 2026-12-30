import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nutrinutri/core/db/app_database.dart';
import 'package:nutrinutri/features/workouts/data/workout_repository.dart';
import 'package:nutrinutri/features/workouts/domain/workout_plan.dart';

WorkoutPlan plan({
  int reps = 12,
  double kg = 10,
  int restSeconds = 60,
  List<WorkoutExercise>? exercises,
}) {
  return WorkoutPlan(
    id: 'ficha-b',
    title: 'Ficha B',
    instructor: 'Prof. Carolina',
    weekdays: const {1, 3, 5},
    seedVersion: 1,
    exercises:
        exercises ??
        [
          WorkoutExercise(
            id: 'remada',
            name: 'Remada alta',
            muscleGroup: 'costas',
            restSeconds: restSeconds,
            sets: [
              WorkoutSetPrescription(reps: reps, weightKg: kg),
              WorkoutSetPrescription(reps: reps, weightKg: kg),
            ],
          ),
        ],
  );
}

void main() {
  late AppDatabase db;
  late WorkoutRepository repo;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    repo = WorkoutRepository(db);
  });

  tearDown(() => db.close());

  test('importa planos e devolve exercícios e séries ordenados', () async {
    await repo.importSeed([plan()]);

    final records = await repo.getPlans();
    expect(records, hasLength(1));

    final record = records.single;
    expect(record.plan.title, 'Ficha B');
    expect(record.plan.instructor, 'Prof. Carolina');
    expect(record.plan.weekdays, {1, 3, 5});
    expect(record.plan.exercises.single.name, 'Remada alta');
    expect(record.plan.exercises.single.restSeconds, 60);
    expect(record.plan.exercises.single.sets, hasLength(2));
    expect(record.lastFinishedAt, isNull);
  });

  test(
    'reimportar atualiza seed e preserva últimos valores do usuário',
    () async {
      await repo.importSeed([plan(reps: 12, kg: 10)]);

      final exerciseId = (await repo.getPlan(
        'ficha-b',
      ))!.plan.exercises.single.id;
      await repo.saveLastSetValues('ficha-b::remada', 0, reps: 15, kg: 20);

      await repo.importSeed([plan(reps: 12, kg: 12.5)]);

      final set = (await repo.getPlan(
        'ficha-b',
      ))!.plan.exercises.single.sets.first;
      expect(exerciseId, 'ficha-b::remada');
      expect(set.weightKg, 12.5);
      expect(set.lastWeightKg, 20);
      expect(set.lastReps, 15);
      expect(set.effectiveWeightKg, 20);
    },
  );

  test('reimportar remove séries que saíram do seed', () async {
    await repo.importSeed([plan()]);
    expect(
      (await repo.getPlan('ficha-b'))!.plan.exercises.single.sets,
      hasLength(2),
    );

    await repo.importSeed([
      WorkoutPlan(
        id: 'ficha-b',
        title: 'Ficha B',
        weekdays: const {1},
        exercises: [
          WorkoutExercise(
            id: 'remada',
            name: 'Remada alta',
            sets: [const WorkoutSetPrescription(reps: 12, weightKg: 10)],
          ),
        ],
      ),
    ]);

    expect(
      (await repo.getPlan('ficha-b'))!.plan.exercises.single.sets,
      hasLength(1),
    );
  });

  test('importação é idempotente', () async {
    await repo.importSeed([plan()]);
    await repo.importSeed([plan()]);

    final records = await repo.getPlans();
    expect(records, hasLength(1));
    expect(records.single.plan.exercises, hasLength(1));
    expect(records.single.plan.exercises.single.sets, hasLength(2));
  });

  test('série por tempo mantém durationSeconds', () async {
    await repo.importSeed([
      WorkoutPlan(
        id: 'prancha-plan',
        title: 'Abdômen',
        weekdays: const {4},
        exercises: [
          WorkoutExercise(
            id: 'prancha',
            name: 'Prancha',
            sets: [
              const WorkoutSetPrescription(
                reps: 0,
                weightKg: 0,
                durationSeconds: 30,
              ),
            ],
          ),
        ],
      ),
    ]);

    final set = (await repo.getPlan(
      'prancha-plan',
    ))!.plan.exercises.single.sets.single;
    expect(set.isTimeBased, isTrue);
    expect(set.durationSeconds, 30);
  });

  test('importa categoria e mantém fichas das duas rotinas', () async {
    await repo.importSeed([
      plan(),
      const WorkoutPlan(
        id: 'calistenia-push',
        title: 'Calistenia — Push',
        category: WorkoutCategory.calisthenics,
        weekdays: {2},
        exercises: [],
      ),
      const WorkoutPlan(
        id: 'boulder',
        title: 'Boulder',
        category: WorkoutCategory.calisthenics,
        weekdays: {1, 3, 5},
        exercises: [],
      ),
    ]);

    final records = await repo.getPlans();
    final byId = {for (final r in records) r.plan.id: r.plan};
    expect(byId['ficha-b']!.category, WorkoutCategory.gym);
    expect(byId['calistenia-push']!.category, WorkoutCategory.calisthenics);
    expect(byId['boulder']!.category, WorkoutCategory.calisthenics);
    expect(byId['boulder']!.exercises, isEmpty);

    // Reimportar só as de academia não apaga as de calistenia.
    await repo.importSeed([plan()]);
    final after = await repo.getPlans();
    expect(after, hasLength(3));
    expect(
      after.where((r) => r.plan.category == WorkoutCategory.calisthenics),
      hasLength(2),
    );
  });
}
