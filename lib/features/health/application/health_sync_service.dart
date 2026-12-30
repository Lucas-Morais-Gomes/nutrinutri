import 'package:nutrinutri/core/services/settings_service.dart';
import 'package:nutrinutri/features/health/data/health_data_source.dart';
import 'package:nutrinutri/features/health/data/health_repository.dart';
import 'package:nutrinutri/features/health/domain/daily_health_data.dart';
import 'package:nutrinutri/features/workouts/application/workout_session_controller.dart';

enum HealthSyncOutcome {
  synced,
  skippedDisabled,
  noPermission,
  unavailable,
  failed,
}

/// Keeps the local health table in sync with Health Connect.
class HealthSyncService {
  HealthSyncService({
    required HealthDataSource source,
    required HealthRepository repository,
    required SettingsService settings,
    Clock? clock,
  }) : _source = source,
       _repository = repository,
       _settings = settings,
       _clock = clock ?? Clock();

  final HealthDataSource _source;
  final HealthRepository _repository;
  final SettingsService _settings;
  final Clock _clock;

  /// Number of local days read: today and the previous 30.
  static const windowDays = 31;

  /// Enables sync: checks availability, asks permission and syncs. Stays
  /// disabled when unavailable or when no permission is granted.
  Future<HealthSyncOutcome> enableAndSync() async {
    final availability = await _source.availability();
    if (availability != HealthAvailability.available) {
      return HealthSyncOutcome.unavailable;
    }
    final Set<HealthMetric> granted;
    try {
      granted = await _source.requestPermissions();
    } catch (error) {
      await _settings.saveHealthLastSyncError(_message(error));
      return HealthSyncOutcome.failed;
    }
    if (granted.isEmpty) return HealthSyncOutcome.noPermission;
    await _settings.saveHealthSyncEnabled(true);
    return _sync(granted);
  }

  /// Syncs recent days when enabled. Automatic runs never ask for permission;
  /// manual runs ask when no metric is granted yet. On failure the previous
  /// stored data is kept and the error is saved for the UI.
  Future<HealthSyncOutcome> syncRecent({bool manual = false}) async {
    if (!await _settings.getHealthSyncEnabled()) {
      return HealthSyncOutcome.skippedDisabled;
    }
    final availability = await _source.availability();
    if (availability != HealthAvailability.available) {
      return HealthSyncOutcome.unavailable;
    }
    var granted = await _source.grantedMetrics();
    if (granted.isEmpty && manual) {
      try {
        granted = await _source.requestPermissions();
      } catch (error) {
        await _settings.saveHealthLastSyncError(_message(error));
        return HealthSyncOutcome.failed;
      }
    }
    if (granted.isEmpty) return HealthSyncOutcome.noPermission;
    return _sync(granted);
  }

  /// Asks for the remaining read permissions and syncs the granted metrics.
  Future<HealthSyncOutcome> completePermissions() async {
    if (!await _settings.getHealthSyncEnabled()) {
      return HealthSyncOutcome.skippedDisabled;
    }
    final availability = await _source.availability();
    if (availability != HealthAvailability.available) {
      return HealthSyncOutcome.unavailable;
    }
    final Set<HealthMetric> granted;
    try {
      granted = await _source.requestPermissions();
    } catch (error) {
      await _settings.saveHealthLastSyncError(_message(error));
      return HealthSyncOutcome.failed;
    }
    if (granted.isEmpty) return HealthSyncOutcome.noPermission;
    return _sync(granted);
  }

  /// Turns sync off without deleting the stored days.
  Future<void> disable() async {
    await _settings.saveHealthSyncEnabled(false);
  }

  Future<HealthSyncOutcome> _sync(Set<HealthMetric> granted) async {
    final now = _clock.now();
    final endDay = healthDay(now);
    final startDay = DateTime(
      endDay.year,
      endDay.month,
      endDay.day - (windowDays - 1),
    );
    try {
      final days = await _source.readDays(
        startDay: startDay,
        endDay: endDay,
        granted: granted,
      );
      await _repository.replaceRange(
        startDay,
        endDay,
        days,
        written: granted,
      );
      await _settings.saveHealthLastSyncAt(now.millisecondsSinceEpoch);
      await _settings.saveHealthLastSyncError(null);
      return HealthSyncOutcome.synced;
    } catch (error) {
      await _settings.saveHealthLastSyncError(_message(error));
      return HealthSyncOutcome.failed;
    }
  }

  String _message(Object error) {
    final text = error.toString().replaceFirst('Exception: ', '').trim();
    return text.isEmpty ? 'health_sync_failed' : text;
  }
}
