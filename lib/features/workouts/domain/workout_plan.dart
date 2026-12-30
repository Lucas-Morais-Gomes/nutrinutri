/// Groups sheets by training style so the user can switch between the gym
/// routine and the calisthenics routine without losing either one.
enum WorkoutCategory {
  gym('gym'),
  calisthenics('calisthenics');

  const WorkoutCategory(this.key);

  final String key;

  static WorkoutCategory fromKey(Object? value) {
    final text = (value ?? '').toString().trim().toLowerCase();
    for (final category in values) {
      if (category.key == text || category.name == text) return category;
    }
    return WorkoutCategory.gym;
  }
}

/// A workout sheet (ficha) with its weekly days and exercise prescriptions.
class WorkoutPlan {
  const WorkoutPlan({
    required this.id,
    required this.title,
    this.instructor,
    required this.weekdays,
    this.coverAsset,
    this.seedVersion = 1,
    this.focus,
    this.cardio,
    this.category = WorkoutCategory.gym,
    required this.exercises,
  });

  final String id;
  final String title;
  final String? instructor;

  /// 1 = Monday ... 7 = Sunday.
  final Set<int> weekdays;
  final String? coverAsset;
  final int seedVersion;

  /// Short goal shown on the sheet, e.g. "develop chest and shoulder width".
  final String? focus;

  /// Cardio recommendation after the strength work, e.g. "20 min treadmill".
  final String? cardio;

  /// Gym or calisthenics routine.
  final WorkoutCategory category;
  final List<WorkoutExercise> exercises;

  WorkoutPlan copyWith({
    String? id,
    String? title,
    String? instructor,
    Set<int>? weekdays,
    String? coverAsset,
    int? seedVersion,
    String? focus,
    String? cardio,
    WorkoutCategory? category,
    List<WorkoutExercise>? exercises,
  }) {
    return WorkoutPlan(
      id: id ?? this.id,
      title: title ?? this.title,
      instructor: instructor ?? this.instructor,
      weekdays: weekdays ?? this.weekdays,
      coverAsset: coverAsset ?? this.coverAsset,
      seedVersion: seedVersion ?? this.seedVersion,
      focus: focus ?? this.focus,
      cardio: cardio ?? this.cardio,
      category: category ?? this.category,
      exercises: exercises ?? this.exercises,
    );
  }
}

class WorkoutExercise {
  const WorkoutExercise({
    required this.id,
    required this.name,
    this.muscleGroup,
    this.photoAsset,
    this.previewAsset,
    this.restSeconds,
    this.met,
    this.notes,
    required this.sets,
  });

  final String id;
  final String name;
  final String? muscleGroup;
  final String? photoAsset;
  final String? previewAsset;

  /// Null means "use the default from settings".
  final int? restSeconds;
  final double? met;
  final String? notes;
  final List<WorkoutSetPrescription> sets;

  WorkoutExercise copyWith({
    String? id,
    String? name,
    String? muscleGroup,
    String? photoAsset,
    String? previewAsset,
    int? restSeconds,
    double? met,
    String? notes,
    List<WorkoutSetPrescription>? sets,
  }) {
    return WorkoutExercise(
      id: id ?? this.id,
      name: name ?? this.name,
      muscleGroup: muscleGroup ?? this.muscleGroup,
      photoAsset: photoAsset ?? this.photoAsset,
      previewAsset: previewAsset ?? this.previewAsset,
      restSeconds: restSeconds ?? this.restSeconds,
      met: met ?? this.met,
      notes: notes ?? this.notes,
      sets: sets ?? this.sets,
    );
  }
}

class WorkoutSetPrescription {
  const WorkoutSetPrescription({
    required this.reps,
    required this.weightKg,
    this.durationSeconds,
    this.lastReps,
    this.lastWeightKg,
  });

  final int reps;
  final double weightKg;
  final int? durationSeconds;

  /// Last values saved by the user; null falls back to the seed prescription.
  final int? lastReps;
  final double? lastWeightKg;

  bool get isTimeBased => (durationSeconds ?? 0) > 0;

  int get effectiveReps => lastReps ?? reps;

  double get effectiveWeightKg => lastWeightKg ?? weightKg;

  WorkoutSetPrescription copyWith({
    int? reps,
    double? weightKg,
    int? durationSeconds,
    int? lastReps,
    double? lastWeightKg,
  }) {
    return WorkoutSetPrescription(
      reps: reps ?? this.reps,
      weightKg: weightKg ?? this.weightKg,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      lastReps: lastReps ?? this.lastReps,
      lastWeightKg: lastWeightKg ?? this.lastWeightKg,
    );
  }
}

/// Reads the seed JSON. Accepts `{ "plans": [...] }` or a bare list.
List<WorkoutPlan> parseWorkoutPlans(Object? raw) {
  final source = raw is Map ? raw['plans'] : raw;
  if (source is! List) return const [];

  final plans = <WorkoutPlan>[];
  for (final item in source) {
    if (item is! Map) continue;
    final id = _string(item['id']);
    final title = _string(item['title']);
    if (id.isEmpty || title.isEmpty) continue;

    final exercises = <WorkoutExercise>[];
    final rawExercises = item['exercises'];
    if (rawExercises is List) {
      for (final exerciseItem in rawExercises) {
        if (exerciseItem is! Map) continue;
        final exercise = _parseExercise(exerciseItem);
        if (exercise != null) exercises.add(exercise);
      }
    }

    plans.add(
      WorkoutPlan(
        id: id,
        title: title,
        instructor: _nullableString(item['instructor']),
        weekdays: _parseWeekdays(item['weekdays']),
        coverAsset: _nullableString(item['coverAsset']),
        seedVersion: _asInt(item['seedVersion']) ?? 1,
        focus: _nullableString(item['focus']),
        cardio: _nullableString(item['cardio']),
        category: WorkoutCategory.fromKey(item['category'] ?? item['modality']),
        exercises: exercises,
      ),
    );
  }
  return plans;
}

WorkoutExercise? _parseExercise(Map item) {
  final id = _string(item['id']);
  final name = _string(item['name']);
  if (id.isEmpty || name.isEmpty) return null;

  final sets = <WorkoutSetPrescription>[];
  final rawSets = item['sets'];
  if (rawSets is List) {
    for (final setItem in rawSets) {
      if (setItem is! Map) continue;
      final set = _parseSet(setItem);
      if (set != null) sets.add(set);
    }
  }

  return WorkoutExercise(
    id: id,
    name: name,
    muscleGroup: _nullableString(item['muscleGroup']),
    photoAsset: _nullableString(item['photoAsset']),
    previewAsset: _nullableString(item['previewAsset']),
    restSeconds: _asInt(item['restSeconds']),
    met: _asDouble(item['met']),
    notes: _nullableString(item['notes']),
    sets: sets,
  );
}

WorkoutSetPrescription? _parseSet(Map item) {
  final duration = _asInt(
    item['durationSeconds'] ?? item['duration'] ?? item['seconds'],
  );
  final weight = _asDouble(item['weightKg'] ?? item['weight']) ?? 0;
  if (weight < 0) return null;

  if (duration != null && duration > 0) {
    return WorkoutSetPrescription(
      reps: 0,
      weightKg: weight,
      durationSeconds: duration,
    );
  }

  final reps = _asInt(item['reps']);
  if (reps == null || reps <= 0) return null;
  return WorkoutSetPrescription(reps: reps, weightKg: weight);
}

String encodeWeekdays(Set<int> days) {
  final sorted = days.where((day) => day >= 1 && day <= 7).toList()..sort();
  return sorted.join(',');
}

Set<int> decodeWeekdays(String raw) {
  final days = <int>{};
  for (final part in raw.split(',')) {
    final value = int.tryParse(part.trim());
    if (value != null && value >= 1 && value <= 7) days.add(value);
  }
  return days;
}

Set<int> _parseWeekdays(Object? raw) {
  if (raw is String) return decodeWeekdays(raw);
  if (raw is List) {
    final days = <int>{};
    for (final item in raw) {
      final value = _asInt(item);
      if (value != null && value >= 1 && value <= 7) days.add(value);
    }
    return days;
  }
  return const {};
}

String _string(Object? value) => (value ?? '').toString().trim();

String? _nullableString(Object? value) {
  final text = _string(value);
  return text.isEmpty ? null : text;
}

int? _asInt(Object? value) {
  if (value is int) return value;
  if (value is num) return value.round();
  if (value is String) return int.tryParse(value.trim());
  return null;
}

double? _asDouble(Object? value) {
  if (value is num) return value.toDouble();
  if (value is String) {
    return double.tryParse(value.trim().replaceAll(',', '.'));
  }
  return null;
}
