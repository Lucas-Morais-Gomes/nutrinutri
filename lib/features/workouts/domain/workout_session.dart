/// Lifecycle of a workout session.
enum WorkoutSessionStatus { active, completed, abandoned }

/// How long has elapsed since [startedAt]. Always derived from the wall clock,
/// so it keeps counting while the app is in the background or closed.
Duration elapsedFor(DateTime now, DateTime startedAt) {
  final elapsed = now.difference(startedAt);
  return elapsed.isNegative ? Duration.zero : elapsed;
}

/// Remaining rest time; never negative.
Duration restRemaining(DateTime now, DateTime endsAt) {
  final remaining = endsAt.difference(now);
  return remaining.isNegative ? Duration.zero : remaining;
}

/// Estimated calories burned: MET x weight (kg) x hours.
double estimateWorkoutCalories({
  required double met,
  required double weightKg,
  required Duration duration,
}) {
  final hours = duration.inSeconds / 3600;
  return met * weightKg * hours;
}

/// A session forgotten for more than 12 h is treated as abandoned.
bool shouldAbandon(DateTime now, DateTime startedAt) {
  return now.difference(startedAt) > const Duration(hours: 12);
}
