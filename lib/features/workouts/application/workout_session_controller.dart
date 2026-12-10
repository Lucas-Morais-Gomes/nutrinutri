import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart' show debugPrint;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nutrinutri/core/domain/nutrition_metric.dart';
import 'package:nutrinutri/core/providers.dart';
import 'package:nutrinutri/features/diary/data/diary_service.dart';
import 'package:nutrinutri/features/diary/domain/diary_entry.dart';
import 'package:nutrinutri/features/workouts/data/workout_repository.dart';
import 'package:nutrinutri/features/workouts/data/workout_session_repository.dart';
import 'package:nutrinutri/features/workouts/domain/workout_plan.dart';
import 'package:nutrinutri/features/workouts/domain/workout_session.dart';
import 'package:nutrinutri/features/workouts/services/local_rest_notifier.dart';
import 'package:nutrinutri/features/workouts/services/rest_notifier.dart';
import 'package:uuid/uuid.dart';

const Object _unset = Object();

/// Injectable wall clock, so timers can be tested deterministically.
class Clock {
  DateTime now() => DateTime.now();
}

final clockProvider = Provider<Clock>((ref) => Clock());

final workoutRepositoryProvider = Provider<WorkoutRepository>((ref) {
  return WorkoutRepository(ref.watch(appDatabaseProvider));
});

final workoutSessionRepositoryProvider = Provider<WorkoutSessionRepository>((
  ref,
) {
  return WorkoutSessionRepository(ref.watch(appDatabaseProvider));
});

final restNotifierProvider = Provider<RestNotifier>((ref) {
  return LocalRestNotifier();
});

/// Writes the finished workout to the diary. Abstract so tests do not need the
/// full sync stack.
abstract class WorkoutDiaryWriter {
  Future<void> add(DiaryEntry entry);
}

class DiaryWorkoutWriter implements WorkoutDiaryWriter {
  DiaryWorkoutWriter(this._diary);

  final DiaryService _diary;

  @override
  Future<void> add(DiaryEntry entry) => _diary.addEntry(entry);
}

final workoutDiaryWriterProvider = Provider<WorkoutDiaryWriter>((ref) {
  return DiaryWorkoutWriter(ref.watch(diaryServiceProvider));
});

class WorkoutSessionState {
  const WorkoutSessionState({
    this.plan,
    this.session,
    this.records = const [],
    this.restEndsAt,
    this.restExerciseId,
    this.restSetPosition,
    this.elapsed = Duration.zero,
    this.restRemaining = Duration.zero,
    this.restTotalSeconds = 0,
    this.isLoading = true,
  });

  final WorkoutPlan? plan;
  final WorkoutSessionSummary? session;
  final List<WorkoutSetRecord> records;
  final DateTime? restEndsAt;
  final String? restExerciseId;
  final int? restSetPosition;
  final Duration elapsed;
  final Duration restRemaining;
  final int restTotalSeconds;
  final bool isLoading;

  bool get isReady => plan != null && session != null;

  bool isSetDone(String exerciseId, int setPosition) {
    return records.any(
      (record) =>
          record.exerciseId == exerciseId && record.setPosition == setPosition,
    );
  }

  int doneSets(String exerciseId) {
    return records.where((record) => record.exerciseId == exerciseId).length;
  }

  WorkoutSessionState copyWith({
    WorkoutPlan? plan,
    WorkoutSessionSummary? session,
    List<WorkoutSetRecord>? records,
    Object? restEndsAt = _unset,
    Object? restExerciseId = _unset,
    Object? restSetPosition = _unset,
    Duration? elapsed,
    Duration? restRemaining,
    int? restTotalSeconds,
    bool? isLoading,
    bool clearRest = false,
  }) {
    return WorkoutSessionState(
      plan: plan ?? this.plan,
      session: session ?? this.session,
      records: records ?? this.records,
      restEndsAt: clearRest
          ? null
          : identical(restEndsAt, _unset)
          ? this.restEndsAt
          : restEndsAt as DateTime?,
      restExerciseId: clearRest
          ? null
          : identical(restExerciseId, _unset)
          ? this.restExerciseId
          : restExerciseId as String?,
      restSetPosition: clearRest
          ? null
          : identical(restSetPosition, _unset)
          ? this.restSetPosition
          : restSetPosition as int?,
      elapsed: elapsed ?? this.elapsed,
      restRemaining: restRemaining ?? this.restRemaining,
      restTotalSeconds: restTotalSeconds ?? this.restTotalSeconds,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class WorkoutSessionController extends Notifier<WorkoutSessionState> {
  static const _defaultMet = 5.0;

  @override
  WorkoutSessionState build() => const WorkoutSessionState();

  Clock get _clock => ref.read(clockProvider);

  Duration get elapsed => state.elapsed;

  Future<void> load(String planId) async {
    state = state.copyWith(isLoading: true);
    final sessions = ref.read(workoutSessionRepositoryProvider);
    var session = await sessions.active(now: _clock.now());
    session ??= await sessions.start(planId, _clock.now());

    final plan =
        (await ref.read(workoutRepositoryProvider).getPlan(session.planId))
            ?.plan;
    if (plan == null) {
      state = const WorkoutSessionState(isLoading: false);
      return;
    }

    final records = await sessions.records(session.id);
    final rest = await sessions.restState(session.id);
    final now = _clock.now();

    DateTime? restEndsAt;
    String? restExerciseId;
    int? restSetPosition;
    if (rest != null) {
      if (rest.endsAt.isAfter(now)) {
        restEndsAt = rest.endsAt;
        restExerciseId = rest.exerciseId;
        restSetPosition = rest.setPosition;
      } else {
        await sessions.clearRest(session.id);
      }
    }

    state = WorkoutSessionState(
      plan: plan,
      session: session,
      records: records,
      restEndsAt: restEndsAt,
      restExerciseId: restExerciseId,
      restSetPosition: restSetPosition,
      elapsed: elapsedFor(now, session.startedAt),
      restRemaining: restEndsAt == null
          ? Duration.zero
          : restRemaining(now, restEndsAt),
      restTotalSeconds: restEndsAt == null
          ? 0
          : restRemaining(now, restEndsAt).inSeconds,
      isLoading: false,
    );
  }

  Future<void> checkSet(String exerciseId, int setPosition) async {
    final plan = state.plan;
    final session = state.session;
    if (plan == null || session == null) return;

    final exercise = _exercise(plan, exerciseId);
    if (exercise == null ||
        setPosition < 0 ||
        setPosition >= exercise.sets.length) {
      return;
    }
    final set = exercise.sets[setPosition];
    final now = _clock.now();
    final sessions = ref.read(workoutSessionRepositoryProvider);

    await sessions.completeSet(
      session.id,
      exerciseId,
      setPosition,
      reps: set.effectiveReps,
      kg: set.effectiveWeightKg,
      now: now,
    );

    // Atualiza a UI antes de mexer em notificação/som: se o aparelho recusar a
    // notificação, a série marcada e o descanso na tela precisam funcionar.
    state = state.copyWith(
      records: await sessions.records(session.id),
      elapsed: elapsedFor(now, session.startedAt),
    );

    try {
      final settings = ref.read(settingsServiceProvider);
      final restSeconds =
          exercise.restSeconds ?? await settings.getRestSeconds();
      final sound = await settings.getRestSound();
      final vibration = await settings.getRestVibration();
      final endsAt = now.add(Duration(seconds: restSeconds));

      await sessions.saveRest(
        sessionId: session.id,
        exerciseId: exerciseId,
        setPosition: setPosition,
        endsAt: endsAt,
        channelId: restChannelId(sound, vibration),
      );

      state = state.copyWith(
        restEndsAt: endsAt,
        restExerciseId: exerciseId,
        restSetPosition: setPosition,
        restRemaining: restRemaining(now, endsAt),
        restTotalSeconds: restSeconds,
      );

      await ref
          .read(restNotifierProvider)
          .schedule(
            endsAt: endsAt,
            sound: sound,
            vibration: vibration,
            title: 'Descanso concluído',
            body: exercise.name,
          );
    } catch (error, stack) {
      // Sem notificação o descanso continua contando na tela.
      debugPrint('NutriNutri: falha ao agendar o descanso: $error\n$stack');
    }
  }

  Future<void> uncheckSet(String exerciseId, int setPosition) async {
    final session = state.session;
    if (session == null) return;

    final sessions = ref.read(workoutSessionRepositoryProvider);
    final wasActiveRest =
        state.restExerciseId == exerciseId &&
        state.restSetPosition == setPosition;

    await sessions.uncompleteSet(session.id, exerciseId, setPosition);
    if (wasActiveRest) {
      await sessions.clearRest(session.id);
    }

    state = state.copyWith(
      records: await sessions.records(session.id),
      restRemaining: Duration.zero,
      restTotalSeconds: 0,
      clearRest: wasActiveRest,
    );

    if (wasActiveRest) {
      await _cancelRestNotification();
    }
  }

  /// Marks every remaining set of [exerciseId] as done without starting rest.
  Future<void> completeExercise(String exerciseId) async {
    final plan = state.plan;
    final session = state.session;
    if (plan == null || session == null) return;

    final exercise = _exercise(plan, exerciseId);
    if (exercise == null) return;

    final sessions = ref.read(workoutSessionRepositoryProvider);
    final now = _clock.now();
    for (var position = 0; position < exercise.sets.length; position++) {
      if (state.isSetDone(exerciseId, position)) continue;
      final set = exercise.sets[position];
      await sessions.completeSet(
        session.id,
        exerciseId,
        position,
        reps: set.effectiveReps,
        kg: set.effectiveWeightKg,
        now: now,
      );
    }

    state = state.copyWith(records: await sessions.records(session.id));
  }

  Future<void> skipRest() async {
    final session = state.session;
    if (session == null) return;

    await ref.read(workoutSessionRepositoryProvider).clearRest(session.id);
    state = state.copyWith(
      restRemaining: Duration.zero,
      restTotalSeconds: 0,
      clearRest: true,
    );
    await _cancelRestNotification();
  }

  void tick(DateTime now) {
    final session = state.session;
    if (session == null) return;

    final endsAt = state.restEndsAt;
    if (endsAt != null && !endsAt.isAfter(now)) {
      final sessions = ref.read(workoutSessionRepositoryProvider);
      final notifier = ref.read(restNotifierProvider);
      unawaited(_finishRest(sessions, notifier, session.id));
      state = state.copyWith(
        elapsed: elapsedFor(now, session.startedAt),
        restRemaining: Duration.zero,
        restTotalSeconds: 0,
        clearRest: true,
      );
      return;
    }

    state = state.copyWith(
      elapsed: elapsedFor(now, session.startedAt),
      restRemaining: endsAt == null
          ? Duration.zero
          : restRemaining(now, endsAt),
    );
  }

  Future<void> _finishRest(
    WorkoutSessionRepository sessions,
    RestNotifier notifier,
    String sessionId,
  ) async {
    await sessions.clearRest(sessionId);
    try {
      await notifier.cancel();
    } catch (error, stack) {
      debugPrint('NutriNutri: falha ao cancelar o descanso: $error\n$stack');
    }
  }

  /// Notificação é opcional: no aparelho ela pode estar bloqueada.
  Future<void> _cancelRestNotification() async {
    try {
      await ref.read(restNotifierProvider).cancel();
    } catch (error, stack) {
      debugPrint('NutriNutri: falha ao cancelar o descanso: $error\n$stack');
    }
  }

  /// Finishes the workout and writes it to the diary exactly once.
  Future<void> finish({required double weightKg}) async {
    final plan = state.plan;
    final session = state.session;
    if (plan == null || session == null) return;
    if (session.diaryEntryId != null) return;

    final now = _clock.now();
    final duration = elapsedFor(now, session.startedAt);
    final calories = estimateWorkoutCalories(
      met: _planMet(plan),
      weightKg: weightKg,
      duration: duration,
    );

    final entry = DiaryEntry(
      id: const Uuid().v4(),
      name: 'Treino: ${plan.title}',
      type: EntryType.exercise,
      timestamp: now,
      durationMinutes: math.max(1, duration.inMinutes),
      metrics: {NutritionMetricType.calories: calories},
    );
    await ref.read(workoutDiaryWriterProvider).add(entry);

    final sessions = ref.read(workoutSessionRepositoryProvider);
    await sessions.finish(session.id, now, diaryEntryId: entry.id);
    await sessions.clearRest(session.id);

    state = state.copyWith(
      session: WorkoutSessionSummary(
        id: session.id,
        planId: session.planId,
        startedAt: session.startedAt,
        finishedAt: now,
        status: WorkoutSessionStatus.completed,
        diaryEntryId: entry.id,
      ),
      elapsed: duration,
      restRemaining: Duration.zero,
      restTotalSeconds: 0,
      clearRest: true,
    );
    await _cancelRestNotification();
  }

  Future<void> abandon() async {
    final session = state.session;
    if (session == null) return;

    await ref.read(workoutSessionRepositoryProvider).abandon(session.id);
    state = state.copyWith(
      restRemaining: Duration.zero,
      restTotalSeconds: 0,
      clearRest: true,
    );
    await _cancelRestNotification();
  }

  double estimateCalories(double weightKg) {
    final plan = state.plan;
    if (plan == null) return 0;
    return estimateWorkoutCalories(
      met: _planMet(plan),
      weightKg: weightKg,
      duration: state.elapsed,
    );
  }

  /// Persists the user's values for the next sessions and updates the plan in
  /// memory. With [applyToAll], every set of the exercise gets the same values.
  Future<void> updateSetValues(
    String exerciseId,
    int setPosition, {
    required int reps,
    required double kg,
    int? durationSeconds,
    bool applyToAll = false,
  }) async {
    final plan = state.plan;
    if (plan == null) return;
    final exercise = _exercise(plan, exerciseId);
    if (exercise == null) return;

    final positions = applyToAll
        ? [for (var i = 0; i < exercise.sets.length; i++) i]
        : [setPosition];
    final repository = ref.read(workoutRepositoryProvider);

    for (final position in positions) {
      if (position < 0 || position >= exercise.sets.length) continue;
      await repository.saveLastSetValues(
        exerciseId,
        position,
        reps: reps,
        kg: kg,
      );
    }

    final updatedSets = [...exercise.sets];
    for (final position in positions) {
      if (position < 0 || position >= updatedSets.length) continue;
      updatedSets[position] = updatedSets[position].copyWith(
        durationSeconds: durationSeconds,
        lastReps: reps,
        lastWeightKg: kg,
      );
    }
    final updatedExercise = exercise.copyWith(sets: updatedSets);
    final updatedExercises = [
      for (final item in plan.exercises)
        item.id == exerciseId ? updatedExercise : item,
    ];
    state = state.copyWith(plan: plan.copyWith(exercises: updatedExercises));
  }

  WorkoutExercise? _exercise(WorkoutPlan plan, String exerciseId) {
    for (final exercise in plan.exercises) {
      if (exercise.id == exerciseId) return exercise;
    }
    return null;
  }

  double _planMet(WorkoutPlan plan) {
    final values = [
      for (final exercise in plan.exercises)
        if (exercise.met != null) exercise.met!,
    ];
    if (values.isEmpty) return _defaultMet;
    return values.reduce((a, b) => a + b) / values.length;
  }
}

final workoutSessionControllerProvider =
    NotifierProvider<WorkoutSessionController, WorkoutSessionState>(
      WorkoutSessionController.new,
    );
