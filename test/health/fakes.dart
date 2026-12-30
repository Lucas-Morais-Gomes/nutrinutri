import 'package:nutrinutri/features/health/data/health_data_source.dart';
import 'package:nutrinutri/features/health/domain/daily_health_data.dart';

class FakeHealthDataSource implements HealthDataSource {
  FakeHealthDataSource({HealthDataSource? delegate}) : delegate = delegate;

  final HealthDataSource? delegate;

  HealthAvailability availabilityValue = HealthAvailability.available;
  Set<HealthMetric> granted = HealthMetric.values.toSet();
  Set<HealthMetric> requestResult = HealthMetric.values.toSet();
  List<DailyHealthData> days = const [];
  Object? readError;

  int availabilityCalls = 0;
  int grantedCalls = 0;
  int requestCount = 0;
  int readCount = 0;
  int openSettingsCount = 0;
  int installCount = 0;
  DateTime? lastStartDay;
  DateTime? lastEndDay;
  Set<HealthMetric>? lastGranted;

  @override
  Future<HealthAvailability> availability() async {
    availabilityCalls++;
    return availabilityValue;
  }

  @override
  Future<Set<HealthMetric>> grantedMetrics() async {
    grantedCalls++;
    return granted;
  }

  @override
  Future<Set<HealthMetric>> requestPermissions() async {
    requestCount++;
    granted = requestResult;
    return granted;
  }

  @override
  Future<List<DailyHealthData>> readDays({
    required DateTime startDay,
    required DateTime endDay,
    required Set<HealthMetric> granted,
  }) async {
    readCount++;
    lastStartDay = startDay;
    lastEndDay = endDay;
    lastGranted = granted;
    final error = readError;
    if (error != null) throw error;
    return days;
  }

  @override
  Future<void> openHealthConnectSettings() async {
    openSettingsCount++;
  }

  @override
  Future<void> installOrUpdateHealthConnect() async {
    installCount++;
  }
}
