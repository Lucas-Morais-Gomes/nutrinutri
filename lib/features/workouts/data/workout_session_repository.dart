import 'package:drift/drift.dart';
import 'package:nutrinutri/core/db/app_database.dart';
import 'package:nutrinutri/features/workouts/domain/workout_session.dart';
import 'package:uuid/uuid.dart';

class WorkoutSessionSummary {
  const WorkoutSessionSummary({
    required this.id,
    required this.planId,
    required this.startedAt,
    required this.status,
    this.finishedAt,
    this.diaryEntryId,
  });

  final String id;
  final String planId;
  final DateTime startedAt;
  final DateTime? finishedAt;
  final WorkoutSessionStatus status;
  final String? diaryEntryId;
}

class WorkoutSetRecord {
  const WorkoutSetRecord({
    required this.exerciseId,
    required this.setPosition,
    required this.reps,
    required this.weightKg,
    required this.completedAt,
  });

  final String exerciseId;
  final int setPosition;
  final int reps;
  final double weightKg;
  final DateTime completedAt;
}

class WorkoutRestStateData {
  const WorkoutRestStateData({
    required this.sessionId,
    required this.exerciseId,
    required this.setPosition,
    required this.endsAt,
    required this.channelId,
  });

  final String sessionId;
  final String exerciseId;
  final int setPosition;
  final DateTime endsAt;
  final String channelId;
}

/// Persists workout sessions, completed sets and the current rest state.
class WorkoutSessionRepository {
  WorkoutSessionRepository(this._db);

  final AppDatabase _db;

  String _setRowId(String exerciseId, int position) => '$exerciseId::$position';

  Future<WorkoutSessionSummary> start(String planId, DateTime now) async {
    final current = await active(now: now);
    if (current != null) {
      throw StateError('A workout session is already active');
    }

    final id = const Uuid().v4();
    await _db
        .into(_db.workoutSessions)
        .insert(
          WorkoutSessionsCompanion.insert(
            id: id,
            planId: planId,
            startedAt: now.millisecondsSinceEpoch,
            status: WorkoutSessionStatus.active.index,
            finishedAt: const Value(null),
            diaryEntryId: const Value(null),
            updatedAt: Value(now.millisecondsSinceEpoch),
            updatedBy: const Value('app'),
            deletedAt: const Value<int?>(null),
          ),
        );

    return WorkoutSessionSummary(
      id: id,
      planId: planId,
      startedAt: now,
      status: WorkoutSessionStatus.active,
    );
  }

  Future<WorkoutSessionSummary?> active({DateTime? now}) async {
    final row =
        await (_db.select(_db.workoutSessions)
              ..where((r) => r.status.equals(WorkoutSessionStatus.active.index))
              ..orderBy([(r) => OrderingTerm.desc(r.startedAt)])
              ..limit(1))
            .getSingleOrNull();
    if (row == null) return null;

    final startedAt = DateTime.fromMillisecondsSinceEpoch(row.startedAt);
    if (shouldAbandon(now ?? DateTime.now(), startedAt)) {
      await abandon(row.id);
      return null;
    }
    return _summary(row);
  }

  Future<WorkoutSessionSummary?> byId(String sessionId) async {
    final row = await (_db.select(
      _db.workoutSessions,
    )..where((r) => r.id.equals(sessionId))).getSingleOrNull();
    return row == null ? null : _summary(row);
  }

  Future<List<WorkoutSetRecord>> records(String sessionId) async {
    final rows =
        await (_db.select(_db.workoutSetRecords)
              ..where((r) => r.sessionId.equals(sessionId))
              ..orderBy([(r) => OrderingTerm.asc(r.completedAt)]))
            .get();
    return [
      for (final row in rows)
        WorkoutSetRecord(
          exerciseId: row.exerciseId,
          setPosition: row.setPosition,
          reps: row.reps,
          weightKg: row.weightKg,
          completedAt: DateTime.fromMillisecondsSinceEpoch(row.completedAt),
        ),
    ];
  }

  Future<void> completeSet(
    String sessionId,
    String exerciseId,
    int setPosition, {
    required int reps,
    required double kg,
    required DateTime now,
  }) async {
    final id = '$sessionId::$exerciseId::$setPosition';
    await _db
        .into(_db.workoutSetRecords)
        .insertOnConflictUpdate(
          WorkoutSetRecordsCompanion.insert(
            id: id,
            sessionId: sessionId,
            exerciseId: exerciseId,
            setPosition: setPosition,
            reps: reps,
            weightKg: kg,
            completedAt: now.millisecondsSinceEpoch,
          ),
        );
    await (_db.update(
      _db.workoutExerciseSets,
    )..where((r) => r.id.equals(_setRowId(exerciseId, setPosition)))).write(
      WorkoutExerciseSetsCompanion(
        lastReps: Value(reps),
        lastWeightKg: Value(kg),
      ),
    );
  }

  Future<void> uncompleteSet(
    String sessionId,
    String exerciseId,
    int setPosition,
  ) async {
    await (_db.delete(_db.workoutSetRecords)..where(
          (r) =>
              r.sessionId.equals(sessionId) &
              r.exerciseId.equals(exerciseId) &
              r.setPosition.equals(setPosition),
        ))
        .go();

    final rest = await restState(sessionId);
    if (rest != null &&
        rest.exerciseId == exerciseId &&
        rest.setPosition == setPosition) {
      await clearRest(sessionId);
    }
  }

  /// Marks every set of [planId] without a record as done, using the user's
  /// last saved values.
  Future<void> completeAll(
    String sessionId,
    String planId, {
    required DateTime now,
  }) async {
    final exercises = await (_db.select(
      _db.workoutExercises,
    )..where((r) => r.planId.equals(planId))).get();
    final done = await records(sessionId);
    final doneKeys = {
      for (final record in done) '${record.exerciseId}#${record.setPosition}',
    };

    for (final exercise in exercises) {
      final sets =
          await (_db.select(_db.workoutExerciseSets)
                ..where((r) => r.exerciseId.equals(exercise.id))
                ..orderBy([(r) => OrderingTerm.asc(r.position)]))
              .get();
      for (final set in sets) {
        if (doneKeys.contains('${exercise.id}#${set.position}')) continue;
        await completeSet(
          sessionId,
          exercise.id,
          set.position,
          reps: set.lastReps,
          kg: set.lastWeightKg,
          now: now,
        );
      }
    }
  }

  Future<WorkoutSessionStatus?> lastStatus(String planId) async {
    final row =
        await (_db.select(_db.workoutSessions)
              ..where((r) => r.planId.equals(planId))
              ..orderBy([(r) => OrderingTerm.desc(r.startedAt)])
              ..limit(1))
            .getSingleOrNull();
    if (row == null) return null;
    return WorkoutSessionStatus.values[row.status];
  }

  Future<void> finish(
    String sessionId,
    DateTime now, {
    String? diaryEntryId,
  }) async {
    await (_db.update(
      _db.workoutSessions,
    )..where((r) => r.id.equals(sessionId))).write(
      WorkoutSessionsCompanion(
        finishedAt: Value(now.millisecondsSinceEpoch),
        status: Value(WorkoutSessionStatus.completed.index),
        diaryEntryId: Value(diaryEntryId),
        updatedAt: Value(now.millisecondsSinceEpoch),
      ),
    );
    await clearRest(sessionId);
  }

  Future<void> abandon(String sessionId) async {
    await (_db.update(
      _db.workoutSessions,
    )..where((r) => r.id.equals(sessionId))).write(
      WorkoutSessionsCompanion(
        status: Value(WorkoutSessionStatus.abandoned.index),
      ),
    );
    await clearRest(sessionId);
  }

  Future<void> saveRest({
    required String sessionId,
    required String exerciseId,
    required int setPosition,
    required DateTime endsAt,
    required String channelId,
  }) async {
    await _db
        .into(_db.workoutRestStates)
        .insertOnConflictUpdate(
          WorkoutRestStatesCompanion.insert(
            sessionId: sessionId,
            exerciseId: exerciseId,
            setPosition: setPosition,
            endsAt: endsAt.millisecondsSinceEpoch,
            channelId: channelId,
          ),
        );
  }

  Future<WorkoutRestStateData?> restState(String sessionId) async {
    final row = await (_db.select(
      _db.workoutRestStates,
    )..where((r) => r.sessionId.equals(sessionId))).getSingleOrNull();
    if (row == null) return null;
    return WorkoutRestStateData(
      sessionId: row.sessionId,
      exerciseId: row.exerciseId,
      setPosition: row.setPosition,
      endsAt: DateTime.fromMillisecondsSinceEpoch(row.endsAt),
      channelId: row.channelId,
    );
  }

  Future<void> clearRest(String sessionId) async {
    await (_db.delete(
      _db.workoutRestStates,
    )..where((r) => r.sessionId.equals(sessionId))).go();
  }

  WorkoutSessionSummary _summary(WorkoutSessionRow row) {
    return WorkoutSessionSummary(
      id: row.id,
      planId: row.planId,
      startedAt: DateTime.fromMillisecondsSinceEpoch(row.startedAt),
      finishedAt: row.finishedAt == null
          ? null
          : DateTime.fromMillisecondsSinceEpoch(row.finishedAt!),
      status: WorkoutSessionStatus.values[row.status],
      diaryEntryId: row.diaryEntryId,
    );
  }
}
