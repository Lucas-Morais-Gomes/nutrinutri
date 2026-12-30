/// Metrics read from the watch via Health Connect.
///
/// The order is also used when listing partial permissions in the UI.
enum HealthMetric {
  activeCalories,
  basalCalories,
  totalCalories,
  steps,
  avgHeartRate,
  restingHeartRate,
  sleepMinutes,
}

/// Local midnight of [date].
DateTime healthDay(DateTime date) => DateTime(date.year, date.month, date.day);

/// Local day ID in `yyyy-MM-dd` format, stored as the primary key.
String healthDayId(DateTime date) {
  final y = date.year.toString().padLeft(4, '0');
  final m = date.month.toString().padLeft(2, '0');
  final d = date.day.toString().padLeft(2, '0');
  return '$y-$m-$d';
}

/// Aggregated watch data for one local day.
class DailyHealthData {
  const DailyHealthData({
    required this.day,
    this.activeCalories,
    this.basalCalories,
    this.totalCalories,
    this.steps,
    this.avgHeartRate,
    this.restingHeartRate,
    this.sleepMinutes,
  });

  /// Local midnight of the day.
  final DateTime day;

  /// Active energy burned, kcal.
  final double? activeCalories;

  /// Basal metabolic energy (BMR), kcal.
  final double? basalCalories;

  /// Active + basal energy, kcal.
  final double? totalCalories;

  final int? steps;

  /// Average heart rate, bpm.
  final double? avgHeartRate;

  /// Resting heart rate, bpm.
  final double? restingHeartRate;

  /// Minutes asleep attributed to this day (wake-up day).
  final int? sleepMinutes;

  bool get hasAnyData =>
      activeCalories != null ||
      basalCalories != null ||
      totalCalories != null ||
      steps != null ||
      avgHeartRate != null ||
      restingHeartRate != null ||
      sleepMinutes != null;

  /// Active calories used for the budget, falling back to `total - basal`
  /// when the watch/Health Connect does not expose active calories directly.
  double? get effectiveActiveCalories {
    final direct = activeCalories;
    if (direct != null) return direct;
    final total = totalCalories;
    final basal = basalCalories;
    if (total == null || basal == null) return null;
    final derived = total - basal;
    return derived < 0 ? 0 : derived;
  }

  /// Fills in the energy values that can be derived from the others.
  DailyHealthData normalized() {
    var active = activeCalories;
    var total = totalCalories;
    final basal = basalCalories;

    if (active == null && total != null && basal != null) {
      final derived = total - basal;
      active = derived < 0 ? 0 : derived;
    }
    if (total == null && basal != null && active != null) {
      total = basal + active;
    }

    return DailyHealthData(
      day: day,
      activeCalories: active,
      basalCalories: basal,
      totalCalories: total,
      steps: steps,
      avgHeartRate: avgHeartRate,
      restingHeartRate: restingHeartRate,
      sleepMinutes: sleepMinutes,
    );
  }
}
