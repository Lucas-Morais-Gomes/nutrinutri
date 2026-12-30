import 'package:nutrinutri/features/health/domain/daily_health_data.dart';

/// Health Connect availability on this device.
enum HealthAvailability { available, updateRequired, unavailable }

/// Read-only gateway to Health Connect, behind which the `health` package
/// lives so sync logic can be tested without a platform channel.
abstract class HealthDataSource {
  Future<HealthAvailability> availability();

  /// Metrics that currently have read permission granted.
  Future<Set<HealthMetric>> grantedMetrics();

  /// Asks read permission for every metric and returns the granted set.
  Future<Set<HealthMetric>> requestPermissions();

  /// Reads and aggregates daily data in `[startDay, endDay]` for the [granted]
  /// metrics only.
  Future<List<DailyHealthData>> readDays({
    required DateTime startDay,
    required DateTime endDay,
    required Set<HealthMetric> granted,
  });

  Future<void> openHealthConnectSettings();

  Future<void> installOrUpdateHealthConnect();
}
