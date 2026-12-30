import 'package:nutrinutri/core/providers.dart';
import 'package:nutrinutri/features/health/application/health_sync_service.dart';
import 'package:nutrinutri/features/health/data/health_connect_data_source.dart';
import 'package:nutrinutri/features/health/data/health_data_source.dart';
import 'package:nutrinutri/features/health/data/health_repository.dart';
import 'package:nutrinutri/features/health/domain/daily_health_data.dart';
import 'package:nutrinutri/features/workouts/application/workout_session_controller.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'health_providers.g.dart';

@Riverpod(keepAlive: true)
HealthDataSource healthDataSource(Ref ref) => HealthConnectDataSource();

@Riverpod(keepAlive: true)
HealthRepository healthRepository(Ref ref) {
  return HealthRepository(
    ref.watch(appDatabaseProvider),
    ref.watch(deviceIdServiceProvider),
  );
}

@Riverpod(keepAlive: true)
HealthSyncService healthSyncService(Ref ref) {
  return HealthSyncService(
    source: ref.watch(healthDataSourceProvider),
    repository: ref.watch(healthRepositoryProvider),
    settings: ref.watch(settingsServiceProvider),
    clock: ref.watch(clockProvider),
  );
}

/// Bumped after any sync or settings change so dependent providers refetch.
@Riverpod(keepAlive: true)
class HealthRevision extends _$HealthRevision {
  @override
  int build() => 0;

  void bump() => state = state + 1;
}

class HealthOverview {
  const HealthOverview({
    required this.enabled,
    required this.availability,
    required this.granted,
    this.lastSyncAtMs,
    this.lastError,
  });

  final bool enabled;
  final HealthAvailability availability;
  final Set<HealthMetric> granted;
  final int? lastSyncAtMs;
  final String? lastError;

  bool get hasAnyPermission => granted.isNotEmpty;

  bool get hasAllPermissions =>
      granted.length == HealthMetric.values.length;
}

@Riverpod(keepAlive: true)
Future<HealthOverview> healthOverview(Ref ref) async {
  ref.watch(healthRevisionProvider);
  final settings = ref.watch(settingsServiceProvider);
  final source = ref.watch(healthDataSourceProvider);

  final enabled = await settings.getHealthSyncEnabled();
  final availability = await source.availability();
  final granted =
      enabled && availability == HealthAvailability.available
      ? await source.grantedMetrics()
      : <HealthMetric>{};
  return HealthOverview(
    enabled: enabled,
    availability: availability,
    granted: granted,
    lastSyncAtMs: await settings.getHealthLastSyncAt(),
    lastError: await settings.getHealthLastSyncError(),
  );
}

@riverpod
Future<DailyHealthData?> healthDay(Ref ref, DateTime date) async {
  ref.watch(healthRevisionProvider);
  return ref.watch(healthRepositoryProvider).getDay(date);
}

class HealthSyncUiState {
  const HealthSyncUiState({this.busy = false});

  final bool busy;
}

@Riverpod(keepAlive: true)
class HealthSyncController extends _$HealthSyncController {
  @override
  HealthSyncUiState build() => const HealthSyncUiState();

  HealthSyncService get _service => ref.read(healthSyncServiceProvider);

  Future<HealthSyncOutcome> enable() {
    return _run(_service.enableAndSync);
  }

  Future<HealthSyncOutcome> completePermissions() {
    return _run(_service.completePermissions);
  }

  Future<HealthSyncOutcome> syncNow() {
    return _run(() => _service.syncRecent(manual: true));
  }

  Future<void> disable() async {
    await _service.disable();
    _bump();
  }

  Future<void> installOrUpdate() async {
    await ref.read(healthDataSourceProvider).installOrUpdateHealthConnect();
  }

  Future<void> openHealthConnect() async {
    await ref.read(healthDataSourceProvider).openHealthConnectSettings();
  }

  Future<HealthSyncOutcome> _run(
    Future<HealthSyncOutcome> Function() action,
  ) async {
    state = const HealthSyncUiState(busy: true);
    try {
      return await action();
    } finally {
      state = const HealthSyncUiState();
      _bump();
    }
  }

  void _bump() {
    ref.read(healthRevisionProvider.notifier).bump();
  }
}
