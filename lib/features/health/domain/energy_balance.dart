import 'package:nutrinutri/features/health/domain/daily_health_data.dart';

/// Effective calories burned that enter the daily budget.
///
/// With watch data, the watch's active calories replace manual workouts (they
/// already include the day's movement). If a manual workout is larger than the
/// watch's active calories, the manual value wins. The two are never summed.
double effectiveCaloriesBurned({
  required double manualBurned,
  DailyHealthData? watchData,
}) {
  final active = watchData?.effectiveActiveCalories;
  if (active == null) return manualBurned;
  return active > manualBurned ? active : manualBurned;
}
