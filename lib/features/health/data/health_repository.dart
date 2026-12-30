import 'package:drift/drift.dart';
import 'package:nutrinutri/core/db/app_database.dart';
import 'package:nutrinutri/core/services/device_id_service.dart';
import 'package:nutrinutri/features/health/domain/daily_health_data.dart';

/// Local storage for aggregated daily watch data, one row per local day.
class HealthRepository {
  HealthRepository(this._db, this._deviceId);

  final AppDatabase _db;
  final DeviceIdService _deviceId;

  Future<DailyHealthData?> getDay(DateTime day) async {
    final id = healthDayId(healthDay(day));
    final row =
        await (_db.select(_db.healthDays)
              ..where((t) => t.id.equals(id) & t.deletedAt.isNull()))
            .getSingleOrNull();
    return row == null ? null : _toDomain(row);
  }

  Future<Map<DateTime, DailyHealthData>> getRange(
    DateTime startDay,
    DateTime endDay,
  ) async {
    final days = _daysBetween(startDay, endDay);
    if (days.isEmpty) return const {};
    final ids = days.map(healthDayId).toList(growable: false);
    final rows = await (_db.select(
      _db.healthDays,
    )..where((t) => t.id.isIn(ids) & t.deletedAt.isNull())).get();
    final byId = {for (final day in days) healthDayId(day): day};
    final result = <DateTime, DailyHealthData>{};
    for (final row in rows) {
      final day = byId[row.id];
      if (day != null) result[day] = _toDomain(row);
    }
    return result;
  }

  /// Upserts [days] in `[startDay, endDay]`, updating only the metrics in
  /// [written]. Metrics of other types keep their stored values. Days in the
  /// range with no new data have only the [written] metrics cleared; rows left
  /// without any metric are removed. Days outside the range are untouched.
  Future<void> replaceRange(
    DateTime startDay,
    DateTime endDay,
    List<DailyHealthData> days, {
    required Set<HealthMetric> written,
  }) async {
    final rangeDays = _daysBetween(startDay, endDay);
    if (rangeDays.isEmpty) return;
    final inRange = {for (final day in rangeDays) healthDayId(day)};
    final incomingById = <String, DailyHealthData>{};
    for (final data in days) {
      final id = healthDayId(healthDay(data.day));
      if (inRange.contains(id)) incomingById[id] = data;
    }

    final existingRows = await (_db.select(
      _db.healthDays,
    )..where((t) => t.id.isIn(inRange))).get();
    final existingById = {for (final row in existingRows) row.id: row};

    final deviceId = await _deviceId.getOrCreate();
    final now = DateTime.now().millisecondsSinceEpoch;

    await _db.transaction(() async {
      for (final day in rangeDays) {
        final id = healthDayId(day);
        final existing = existingById[id];
        final incoming = incomingById[id];

        final activeCalories = _pickReal(
          written.contains(HealthMetric.activeCalories),
          existing?.activeCalories,
          incoming?.activeCalories,
        );
        final basalCalories = _pickReal(
          written.contains(HealthMetric.basalCalories),
          existing?.basalCalories,
          incoming?.basalCalories,
        );
        final totalCalories = _pickReal(
          written.contains(HealthMetric.totalCalories),
          existing?.totalCalories,
          incoming?.totalCalories,
        );
        final steps = written.contains(HealthMetric.steps)
            ? incoming?.steps
            : existing?.steps;
        final avgHeartRate = _pickReal(
          written.contains(HealthMetric.avgHeartRate),
          existing?.avgHeartRate,
          incoming?.avgHeartRate,
        );
        final restingHeartRate = _pickReal(
          written.contains(HealthMetric.restingHeartRate),
          existing?.restingHeartRate,
          incoming?.restingHeartRate,
        );
        final sleepMinutes = written.contains(HealthMetric.sleepMinutes)
            ? incoming?.sleepMinutes
            : existing?.sleepMinutes;

        final hasAny =
            activeCalories != null ||
            basalCalories != null ||
            totalCalories != null ||
            steps != null ||
            avgHeartRate != null ||
            restingHeartRate != null ||
            sleepMinutes != null;

        if (!hasAny) {
          if (existing != null) {
            await (_db.delete(
              _db.healthDays,
            )..where((t) => t.id.equals(id))).go();
          }
          continue;
        }

        await _db
            .into(_db.healthDays)
            .insert(
              HealthDaysCompanion(
                id: Value(id),
                activeCalories: Value(activeCalories),
                basalCalories: Value(basalCalories),
                totalCalories: Value(totalCalories),
                steps: Value(steps),
                avgHeartRate: Value(avgHeartRate),
                restingHeartRate: Value(restingHeartRate),
                sleepMinutes: Value(sleepMinutes),
                updatedAt: Value(now),
                updatedBy: Value(deviceId),
                deletedAt: const Value(null),
              ),
              mode: InsertMode.insertOrReplace,
            );
      }
    });
  }

  List<DateTime> _daysBetween(DateTime startDay, DateTime endDay) {
    final start = healthDay(startDay);
    final end = healthDay(endDay);
    final days = <DateTime>[];
    for (
      var d = start;
      !d.isAfter(end);
      d = DateTime(d.year, d.month, d.day + 1)
    ) {
      days.add(d);
    }
    return days;
  }

  double? _pickReal(bool isWritten, double? current, double? incoming) {
    if (!isWritten) return current;
    if (incoming == null) return null;
    return (incoming * 10).roundToDouble() / 10;
  }

  DailyHealthData _toDomain(HealthDayRow row) {
    final parts = row.id.split('-');
    final day = parts.length == 3
        ? DateTime(
            int.parse(parts[0]),
            int.parse(parts[1]),
            int.parse(parts[2]),
          )
        : DateTime.now();
    return DailyHealthData(
      day: day,
      activeCalories: row.activeCalories,
      basalCalories: row.basalCalories,
      totalCalories: row.totalCalories,
      steps: row.steps,
      avgHeartRate: row.avgHeartRate,
      restingHeartRate: row.restingHeartRate,
      sleepMinutes: row.sleepMinutes,
    );
  }
}
