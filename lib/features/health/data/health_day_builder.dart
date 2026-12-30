import 'package:health/health.dart';
import 'package:nutrinutri/features/health/domain/daily_health_data.dart';

const _asleepTypes = <HealthDataType>{
  HealthDataType.SLEEP_ASLEEP,
  HealthDataType.SLEEP_LIGHT,
  HealthDataType.SLEEP_DEEP,
  HealthDataType.SLEEP_REM,
  HealthDataType.SLEEP_UNKNOWN,
};

/// Turns raw Health Connect points into normalized per-day aggregates.
///
/// - [intervalPoints]: 24h interval aggregates for steps, active/total energy
///   and average heart rate.
/// - [basalPoints], [restingHeartRatePoints], [sleepPoints]: raw records for
///   types Health Connect does not aggregate over intervals.
List<DailyHealthData> buildHealthDays({
  required DateTime startDay,
  required DateTime endDay,
  required List<HealthDataPoint> intervalPoints,
  required List<HealthDataPoint> basalPoints,
  required List<HealthDataPoint> restingHeartRatePoints,
  required List<HealthDataPoint> sleepPoints,
}) {
  final start = healthDay(startDay);
  final end = healthDay(endDay);
  bool inRange(DateTime day) => !day.isBefore(start) && !day.isAfter(end);

  final acc = <DateTime, _DayAccumulator>{};
  _DayAccumulator at(DateTime day) =>
      acc.putIfAbsent(healthDay(day), _DayAccumulator.new);

  for (final point in intervalPoints) {
    final day = healthDay(point.dateFrom);
    if (!inRange(day)) continue;
    final target = at(day);
    final value = _numericValue(point);
    switch (point.type) {
      case HealthDataType.STEPS:
        target.steps = (target.steps ?? 0) + value;
      case HealthDataType.ACTIVE_ENERGY_BURNED:
        target.active = (target.active ?? 0) + value;
      case HealthDataType.TOTAL_CALORIES_BURNED:
        target.total = (target.total ?? 0) + value;
      case HealthDataType.HEART_RATE:
        final ms = point.dateTo.difference(point.dateFrom).inMilliseconds;
        final weight = ms > 0 ? ms : 1;
        target.hrWeighted = (target.hrWeighted ?? 0) + value * weight;
        target.hrWeight = (target.hrWeight ?? 0) + weight;
      default:
        break;
    }
  }

  for (final point in basalPoints) {
    final day = healthDay(point.dateFrom);
    if (!inRange(day)) continue;
    final target = at(day);
    target.basal = (target.basal ?? 0) + _numericValue(point);
  }

  for (final point in restingHeartRatePoints) {
    final day = healthDay(point.dateFrom);
    if (!inRange(day)) continue;
    final target = at(day);
    final atTime = point.dateTo;
    if (target.restingAt == null || !atTime.isBefore(target.restingAt!)) {
      target.restingAt = atTime;
      target.resting = _numericValue(point);
    }
  }

  final sessions = sleepPoints
      .where((p) => p.type == HealthDataType.SLEEP_SESSION)
      .toList(growable: false);
  final stages = sleepPoints
      .where((p) => _asleepTypes.contains(p.type))
      .toList(growable: false);
  final sleepMsByDay = <DateTime, int>{};

  void addSleep(DateTime day, int ms) {
    if (ms <= 0) return;
    sleepMsByDay[day] = (sleepMsByDay[day] ?? 0) + ms;
  }

  if (sessions.isNotEmpty) {
    final attached = List<bool>.filled(stages.length, false);
    for (final session in sessions) {
      final wakeDay = healthDay(session.dateTo);
      for (var i = 0; i < stages.length; i++) {
        final stage = stages[i];
        final overlap = _overlapMs(
          stage.dateFrom,
          stage.dateTo,
          session.dateFrom,
          session.dateTo,
        );
        if (overlap > 0) {
          attached[i] = true;
          addSleep(wakeDay, overlap);
        }
      }
    }
    for (var i = 0; i < stages.length; i++) {
      if (attached[i]) continue;
      final stage = stages[i];
      addSleep(
        healthDay(stage.dateTo),
        stage.dateTo.difference(stage.dateFrom).inMilliseconds,
      );
    }
  } else {
    for (final stage in stages) {
      addSleep(
        healthDay(stage.dateTo),
        stage.dateTo.difference(stage.dateFrom).inMilliseconds,
      );
    }
  }

  for (final entry in sleepMsByDay.entries) {
    if (!inRange(entry.key)) continue;
    final minutes = (entry.value / 60000).round();
    if (minutes > 0) at(entry.key).sleep = minutes;
  }

  final result = <DailyHealthData>[];
  for (final entry in acc.entries) {
    final a = entry.value;
    if (!a.hasAny) continue;
    final hrWeight = a.hrWeight;
    final data = DailyHealthData(
      day: entry.key,
      activeCalories: a.active,
      basalCalories: a.basal,
      totalCalories: a.total,
      steps: a.steps?.round(),
      avgHeartRate: hrWeight != null && hrWeight > 0
          ? a.hrWeighted! / hrWeight
          : null,
      restingHeartRate: a.resting,
      sleepMinutes: a.sleep,
    );
    if (!data.hasAnyData) continue;
    result.add(data.normalized());
  }
  result.sort((a, b) => a.day.compareTo(b.day));
  return result;
}

double _numericValue(HealthDataPoint point) {
  final value = point.value;
  return value is NumericHealthValue ? value.numericValue.toDouble() : 0;
}

int _overlapMs(DateTime aStart, DateTime aEnd, DateTime bStart, DateTime bEnd) {
  final startMs = aStart.millisecondsSinceEpoch;
  final endMs = aEnd.millisecondsSinceEpoch;
  final otherStartMs = bStart.millisecondsSinceEpoch;
  final otherEndMs = bEnd.millisecondsSinceEpoch;
  final start = startMs > otherStartMs ? startMs : otherStartMs;
  final end = endMs < otherEndMs ? endMs : otherEndMs;
  final overlap = end - start;
  return overlap > 0 ? overlap : 0;
}

class _DayAccumulator {
  double? active;
  double? basal;
  double? total;
  double? steps;
  double? hrWeighted;
  double? hrWeight;
  double? resting;
  DateTime? restingAt;
  int? sleep;

  bool get hasAny =>
      active != null ||
      basal != null ||
      total != null ||
      steps != null ||
      hrWeighted != null ||
      resting != null ||
      sleep != null;
}
