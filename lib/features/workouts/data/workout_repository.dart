import 'package:drift/drift.dart';
import 'package:nutrinutri/core/db/app_database.dart';
import 'package:nutrinutri/features/workouts/domain/workout_plan.dart';
import 'package:nutrinutri/features/workouts/domain/workout_session.dart';

/// A plan as stored in the database, with the last finished session date.
class WorkoutPlanRecord {
  const WorkoutPlanRecord({required this.plan, this.lastFinishedAt});

  final WorkoutPlan plan;
  final DateTime? lastFinishedAt;
}

/// Reads and writes workout sheets. Seed rows (`seedReps`/`seedWeightKg`) are
/// kept apart from the user's last values (`lastReps`/`lastWeightKg`) so
/// reimporting the seed never erases what the user adjusted in the gym.
class WorkoutRepository {
  WorkoutRepository(this._db);

  final AppDatabase _db;

  String exerciseRowId(String planId, String exerciseId) =>
      '$planId::$exerciseId';

  String setRowId(String planId, String exerciseId, int position) =>
      '${exerciseRowId(planId, exerciseId)}::$position';

  Future<void> importSeed(List<WorkoutPlan> plans) async {
    final now = DateTime.now().millisecondsSinceEpoch;
    await _db.transaction(() async {
      for (final plan in plans) {
        await _db
            .into(_db.workoutPlans)
            .insertOnConflictUpdate(
              WorkoutPlansCompanion.insert(
                id: plan.id,
                title: plan.title,
                instructor: Value(plan.instructor),
                weekdays: encodeWeekdays(plan.weekdays),
                coverAsset: Value(plan.coverAsset),
                seedVersion: Value(plan.seedVersion),
                focus: Value(plan.focus),
                cardio: Value(plan.cardio),
                category: Value(plan.category.key),
                updatedAt: Value(now),
                updatedBy: const Value('seed'),
                deletedAt: const Value<int?>(null),
              ),
            );

        final keptExerciseIds = <String>{};
        for (var index = 0; index < plan.exercises.length; index++) {
          final exercise = plan.exercises[index];
          final exerciseId = exerciseRowId(plan.id, exercise.id);
          keptExerciseIds.add(exerciseId);

          await _db
              .into(_db.workoutExercises)
              .insertOnConflictUpdate(
                WorkoutExercisesCompanion.insert(
                  id: exerciseId,
                  planId: plan.id,
                  position: index,
                  name: exercise.name,
                  muscleGroup: Value(exercise.muscleGroup),
                  photoAsset: Value(exercise.photoAsset),
                  previewAsset: Value(exercise.previewAsset),
                  restSeconds: Value(exercise.restSeconds),
                  met: Value(exercise.met),
                  notes: Value(exercise.notes),
                  updatedAt: Value(now),
                  updatedBy: const Value('seed'),
                  deletedAt: const Value<int?>(null),
                ),
              );

          for (var position = 0; position < exercise.sets.length; position++) {
            final set = exercise.sets[position];
            final setId = setRowId(plan.id, exercise.id, position);
            final existing = await (_db.select(
              _db.workoutExerciseSets,
            )..where((row) => row.id.equals(setId))).getSingleOrNull();

            if (existing == null) {
              await _db
                  .into(_db.workoutExerciseSets)
                  .insert(
                    WorkoutExerciseSetsCompanion.insert(
                      id: setId,
                      exerciseId: exerciseId,
                      position: position,
                      seedReps: set.reps,
                      seedWeightKg: set.weightKg,
                      lastReps: set.reps,
                      lastWeightKg: set.weightKg,
                      durationSeconds: Value(set.durationSeconds),
                    ),
                  );
            } else {
              // Only the seed prescription changes; user's last values stay.
              await (_db.update(
                _db.workoutExerciseSets,
              )..where((row) => row.id.equals(setId))).write(
                WorkoutExerciseSetsCompanion(
                  seedReps: Value(set.reps),
                  seedWeightKg: Value(set.weightKg),
                  durationSeconds: Value(set.durationSeconds),
                ),
              );
            }
          }

          final positions = [
            for (var position = 0; position < exercise.sets.length; position++)
              position,
          ];
          if (positions.isEmpty) {
            await (_db.delete(
              _db.workoutExerciseSets,
            )..where((row) => row.exerciseId.equals(exerciseId))).go();
          } else {
            await (_db.delete(_db.workoutExerciseSets)..where(
                  (row) =>
                      row.exerciseId.equals(exerciseId) &
                      row.position.isNotIn(positions),
                ))
                .go();
          }
        }

        final staleExercises = await (_db.select(
          _db.workoutExercises,
        )..where((row) => row.planId.equals(plan.id))).get();
        for (final stale in staleExercises) {
          if (keptExerciseIds.contains(stale.id)) continue;
          await (_db.delete(
            _db.workoutExerciseSets,
          )..where((row) => row.exerciseId.equals(stale.id))).go();
          await (_db.delete(
            _db.workoutExercises,
          )..where((row) => row.id.equals(stale.id))).go();
        }
      }
    });
  }

  Future<List<WorkoutPlanRecord>> getPlans() async {
    final planRows = await (_db.select(
      _db.workoutPlans,
    )..orderBy([(row) => OrderingTerm.asc(row.title)])).get();
    if (planRows.isEmpty) return const [];

    final exerciseRows = await (_db.select(
      _db.workoutExercises,
    )..orderBy([(row) => OrderingTerm.asc(row.position)])).get();
    final setRows = await (_db.select(
      _db.workoutExerciseSets,
    )..orderBy([(row) => OrderingTerm.asc(row.position)])).get();
    final completedSessions =
        await (_db.select(_db.workoutSessions)..where(
              (row) => row.status.equals(WorkoutSessionStatus.completed.index),
            ))
            .get();

    final exercisesByPlan = <String, List<WorkoutExerciseRow>>{};
    for (final row in exerciseRows) {
      exercisesByPlan.putIfAbsent(row.planId, () => []).add(row);
    }

    final setsByExercise = <String, List<WorkoutExerciseSetRow>>{};
    for (final row in setRows) {
      setsByExercise.putIfAbsent(row.exerciseId, () => []).add(row);
    }

    final lastFinishedByPlan = <String, DateTime>{};
    for (final session in completedSessions) {
      final finishedAt = session.finishedAt;
      if (finishedAt == null) continue;
      final current = lastFinishedByPlan[session.planId];
      if (current == null || finishedAt > current.millisecondsSinceEpoch) {
        lastFinishedByPlan[session.planId] =
            DateTime.fromMillisecondsSinceEpoch(finishedAt);
      }
    }

    return [
      for (final plan in planRows)
        WorkoutPlanRecord(
          plan: WorkoutPlan(
            id: plan.id,
            title: plan.title,
            instructor: plan.instructor,
            weekdays: decodeWeekdays(plan.weekdays),
            coverAsset: plan.coverAsset,
            seedVersion: plan.seedVersion,
            focus: plan.focus,
            cardio: plan.cardio,
            category: WorkoutCategory.fromKey(plan.category),
            exercises: [
              for (final exercise in exercisesByPlan[plan.id] ?? const [])
                WorkoutExercise(
                  id: exercise.id,
                  name: exercise.name,
                  muscleGroup: exercise.muscleGroup,
                  photoAsset: exercise.photoAsset,
                  previewAsset: exercise.previewAsset,
                  restSeconds: exercise.restSeconds,
                  met: exercise.met,
                  notes: exercise.notes,
                  sets: [
                    for (final set in setsByExercise[exercise.id] ?? const [])
                      WorkoutSetPrescription(
                        reps: set.seedReps,
                        weightKg: set.seedWeightKg,
                        durationSeconds: set.durationSeconds,
                        lastReps: set.lastReps,
                        lastWeightKg: set.lastWeightKg,
                      ),
                  ],
                ),
            ],
          ),
          lastFinishedAt: lastFinishedByPlan[plan.id],
        ),
    ];
  }

  Future<WorkoutPlanRecord?> getPlan(String id) async {
    final plans = await getPlans();
    for (final record in plans) {
      if (record.plan.id == id) return record;
    }
    return null;
  }

  Future<void> saveLastSetValues(
    String exerciseId,
    int setPosition, {
    required int reps,
    required double kg,
  }) async {
    final id = '$exerciseId::$setPosition';
    await (_db.update(
      _db.workoutExerciseSets,
    )..where((row) => row.id.equals(id))).write(
      WorkoutExerciseSetsCompanion(
        lastReps: Value(reps),
        lastWeightKg: Value(kg),
      ),
    );
  }
}
