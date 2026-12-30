import 'dart:io';

import 'package:flutter/services.dart';
import 'package:health/health.dart';
import 'package:nutrinutri/features/health/data/health_data_source.dart';
import 'package:nutrinutri/features/health/data/health_day_builder.dart';
import 'package:nutrinutri/features/health/domain/daily_health_data.dart';

/// Representative Health Connect type for each metric.
const _representativeType = <HealthMetric, HealthDataType>{
  HealthMetric.activeCalories: HealthDataType.ACTIVE_ENERGY_BURNED,
  HealthMetric.basalCalories: HealthDataType.BASAL_ENERGY_BURNED,
  HealthMetric.totalCalories: HealthDataType.TOTAL_CALORIES_BURNED,
  HealthMetric.steps: HealthDataType.STEPS,
  HealthMetric.avgHeartRate: HealthDataType.HEART_RATE,
  HealthMetric.restingHeartRate: HealthDataType.RESTING_HEART_RATE,
  HealthMetric.sleepMinutes: HealthDataType.SLEEP_SESSION,
};

const _readTypes = <HealthDataType>[
  HealthDataType.ACTIVE_ENERGY_BURNED,
  HealthDataType.BASAL_ENERGY_BURNED,
  HealthDataType.TOTAL_CALORIES_BURNED,
  HealthDataType.STEPS,
  HealthDataType.HEART_RATE,
  HealthDataType.RESTING_HEART_RATE,
  HealthDataType.SLEEP_SESSION,
];

const _sleepStageTypes = <HealthDataType>[
  HealthDataType.SLEEP_ASLEEP,
  HealthDataType.SLEEP_LIGHT,
  HealthDataType.SLEEP_DEEP,
  HealthDataType.SLEEP_REM,
  HealthDataType.SLEEP_UNKNOWN,
];

const _settingsChannel = MethodChannel('sk.popelis.nutrinutri/health');

/// Reads the watch data that Zepp (and other apps) write to Health Connect.
class HealthConnectDataSource implements HealthDataSource {
  HealthConnectDataSource({Health? health}) : _health = health ?? Health();

  final Health _health;
  bool _configured = false;

  Future<void> _ensureConfigured() async {
    if (_configured) return;
    await _health.configure();
    _configured = true;
  }

  bool get _isAndroid => Platform.isAndroid;

  @override
  Future<HealthAvailability> availability() async {
    if (!_isAndroid) return HealthAvailability.unavailable;
    await _ensureConfigured();
    final status = await _health.getHealthConnectSdkStatus();
    switch (status) {
      case HealthConnectSdkStatus.sdkAvailable:
        return HealthAvailability.available;
      case HealthConnectSdkStatus.sdkUnavailableProviderUpdateRequired:
        return HealthAvailability.updateRequired;
      default:
        return HealthAvailability.unavailable;
    }
  }

  @override
  Future<Set<HealthMetric>> grantedMetrics() async {
    if (!_isAndroid) return const {};
    await _ensureConfigured();
    final granted = <HealthMetric>{};
    for (final metric in HealthMetric.values) {
      final type = _representativeType[metric]!;
      try {
        final ok = await _health.hasPermissions(
          [type],
          permissions: [HealthDataAccess.READ],
        );
        if (ok == true) granted.add(metric);
      } catch (_) {
        // Treat a failed check as not granted.
      }
    }
    return granted;
  }

  @override
  Future<Set<HealthMetric>> requestPermissions() async {
    if (!_isAndroid) return const {};
    await _ensureConfigured();
    await _health.requestAuthorization(
      _readTypes,
      permissions: List.filled(_readTypes.length, HealthDataAccess.READ),
    );
    return grantedMetrics();
  }

  @override
  Future<List<DailyHealthData>> readDays({
    required DateTime startDay,
    required DateTime endDay,
    required Set<HealthMetric> granted,
  }) async {
    if (!_isAndroid || granted.isEmpty) return const [];
    await _ensureConfigured();

    // End exclusive: include the whole endDay.
    final start = healthDay(startDay);
    final endExclusive = DateTime(
      endDay.year,
      endDay.month,
      endDay.day + 1,
    );

    final intervalTypes = <HealthDataType>[
      if (granted.contains(HealthMetric.steps)) HealthDataType.STEPS,
      if (granted.contains(HealthMetric.activeCalories))
        HealthDataType.ACTIVE_ENERGY_BURNED,
      if (granted.contains(HealthMetric.totalCalories))
        HealthDataType.TOTAL_CALORIES_BURNED,
      if (granted.contains(HealthMetric.avgHeartRate))
        HealthDataType.HEART_RATE,
    ];

    final intervalPoints = intervalTypes.isEmpty
        ? <HealthDataPoint>[]
        : await _health.getHealthIntervalDataFromTypes(
            startDate: start,
            endDate: endExclusive,
            types: intervalTypes,
            interval: 86400,
          );

    final basalPoints = granted.contains(HealthMetric.basalCalories)
        ? await _health.getHealthDataFromTypes(
            types: [HealthDataType.BASAL_ENERGY_BURNED],
            startTime: start,
            endTime: endExclusive,
            preferredUnits: const {
              HealthDataType.BASAL_ENERGY_BURNED: HealthDataUnit.KILOCALORIE,
            },
          )
        : <HealthDataPoint>[];

    final restingPoints = granted.contains(HealthMetric.restingHeartRate)
        ? await _health.getHealthDataFromTypes(
            types: [HealthDataType.RESTING_HEART_RATE],
            startTime: start,
            endTime: endExclusive,
          )
        : <HealthDataPoint>[];

    final sleepPoints = granted.contains(HealthMetric.sleepMinutes)
        ? await _health.getHealthDataFromTypes(
            types: [
              HealthDataType.SLEEP_SESSION,
              ..._sleepStageTypes,
            ],
            startTime: start,
            endTime: endExclusive,
          )
        : <HealthDataPoint>[];

    return buildHealthDays(
      startDay: start,
      endDay: endDay,
      intervalPoints: intervalPoints,
      basalPoints: basalPoints,
      restingHeartRatePoints: restingPoints,
      sleepPoints: sleepPoints,
    );
  }

  @override
  Future<void> openHealthConnectSettings() async {
    if (!_isAndroid) return;
    await _settingsChannel.invokeMethod<void>('openHealthConnectSettings');
  }

  @override
  Future<void> installOrUpdateHealthConnect() async {
    if (!_isAndroid) return;
    await _ensureConfigured();
    await _health.installHealthConnect();
  }
}
