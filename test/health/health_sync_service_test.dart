import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nutrinutri/core/db/app_database.dart';
import 'package:nutrinutri/core/services/device_id_service.dart';
import 'package:nutrinutri/core/services/settings_service.dart';
import 'package:nutrinutri/features/health/application/health_sync_service.dart';
import 'package:nutrinutri/features/health/data/health_data_source.dart';
import 'package:nutrinutri/features/health/data/health_repository.dart';
import 'package:nutrinutri/features/health/domain/daily_health_data.dart';
import 'package:nutrinutri/features/workouts/application/workout_session_controller.dart';

import 'fakes.dart';

class _TestClock extends Clock {
  DateTime value = DateTime(2026, 12, 30, 9, 30);

  @override
  DateTime now() => value;
}

void main() {
  late AppDatabase db;
  late SettingsService settings;
  late HealthRepository repository;
  late FakeHealthDataSource source;
  late _TestClock clock;
  late HealthSyncService service;

  final today = DateTime(2026, 12, 30);

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    final deviceId = DeviceIdService(db);
    settings = SettingsService(db, deviceId);
    repository = HealthRepository(db, deviceId);
    source = FakeHealthDataSource();
    clock = _TestClock();
    service = HealthSyncService(
      source: source,
      repository: repository,
      settings: settings,
      clock: clock,
    );
  });

  tearDown(() => db.close());

  test('desativado não lê nem pede permissão', () async {
    final outcome = await service.syncRecent(manual: true);

    expect(outcome, HealthSyncOutcome.skippedDisabled);
    expect(source.grantedCalls, 0);
    expect(source.requestCount, 0);
    expect(source.readCount, 0);
  });

  test('automático sem permissão não pede permissão', () async {
    await settings.saveHealthSyncEnabled(true);
    source.granted = {};

    final outcome = await service.syncRecent();

    expect(outcome, HealthSyncOutcome.noPermission);
    expect(source.requestCount, 0);
    expect(source.readCount, 0);
  });

  test('manual sem permissão pede e sincroniza', () async {
    await settings.saveHealthSyncEnabled(true);
    source.granted = {};
    source.requestResult = {HealthMetric.steps};
    source.days = [
      DailyHealthData(day: today, steps: 3210),
    ];

    final outcome = await service.syncRecent(manual: true);

    expect(outcome, HealthSyncOutcome.synced);
    expect(source.requestCount, 1);
    expect(await repository.getDay(today), isNotNull);
    expect((await repository.getDay(today))!.steps, 3210);
  });

  test('janela de 31 dias até hoje e sincroniza só métricas concedidas', () async {
    await settings.saveHealthSyncEnabled(true);
    source.granted = {HealthMetric.steps, HealthMetric.activeCalories};
    source.days = [
      DailyHealthData(day: today, steps: 1000, activeCalories: 250),
      DailyHealthData(
        day: today.subtract(const Duration(days: 2)),
        steps: 800,
      ),
    ];

    final outcome = await service.syncRecent();

    expect(outcome, HealthSyncOutcome.synced);
    expect(source.lastStartDay, DateTime(2026, 11, 30));
    expect(source.lastEndDay, today);
    expect(source.lastGranted, {HealthMetric.steps, HealthMetric.activeCalories});
    expect(await settings.getHealthLastSyncAt(), clock.value.millisecondsSinceEpoch);
    expect(await settings.getHealthLastSyncError(), isNull);
  });

  test('sucesso limpa erro anterior', () async {
    await settings.saveHealthSyncEnabled(true);
    await settings.saveHealthLastSyncError('falha antiga');

    final outcome = await service.syncRecent();

    expect(outcome, HealthSyncOutcome.synced);
    expect(await settings.getHealthLastSyncError(), isNull);
  });

  test('exceção na leitura marca falha, grava erro e preserva dados antigos', () async {
    await settings.saveHealthSyncEnabled(true);
    source.days = [DailyHealthData(day: today, steps: 4321)];
    await service.syncRecent();
    source.readError = Exception('sem conexão com o Health Connect');

    final outcome = await service.syncRecent();

    expect(outcome, HealthSyncOutcome.failed);
    expect(await settings.getHealthLastSyncError(), contains('sem conexão'));
    final old = await repository.getDay(today);
    expect(old!.steps, 4321);
  });

  test('enableAndSync indisponível continua desativado', () async {
    source.availabilityValue = HealthAvailability.unavailable;

    final outcome = await service.enableAndSync();

    expect(outcome, HealthSyncOutcome.unavailable);
    expect(await settings.getHealthSyncEnabled(), isFalse);
    expect(source.requestCount, 0);
  });

  test('enableAndSync precisa atualizar continua desativado', () async {
    source.availabilityValue = HealthAvailability.updateRequired;

    final outcome = await service.enableAndSync();

    expect(outcome, HealthSyncOutcome.unavailable);
    expect(await settings.getHealthSyncEnabled(), isFalse);
  });

  test('enableAndSync com permissão negada fica desativado', () async {
    source.requestResult = {};

    final outcome = await service.enableAndSync();

    expect(outcome, HealthSyncOutcome.noPermission);
    expect(await settings.getHealthSyncEnabled(), isFalse);
    expect(source.readCount, 0);
  });

  test('enableAndSync com permissão concedida ativa e sincroniza', () async {
    source.granted = {};
    source.requestResult = {HealthMetric.steps, HealthMetric.sleepMinutes};
    source.days = [
      DailyHealthData(day: today, steps: 2000, sleepMinutes: 450),
    ];

    final outcome = await service.enableAndSync();

    expect(outcome, HealthSyncOutcome.synced);
    expect(await settings.getHealthSyncEnabled(), isTrue);
    expect(source.requestCount, 1);
    expect((await repository.getDay(today))!.sleepMinutes, 450);
  });

  test('completePermissions pede as permissões restantes e sincroniza', () async {
    await settings.saveHealthSyncEnabled(true);
    source.granted = {HealthMetric.steps};
    source.requestResult = HealthMetric.values.toSet();
    source.days = [DailyHealthData(day: today, steps: 900, activeCalories: 300)];

    final outcome = await service.completePermissions();

    expect(outcome, HealthSyncOutcome.synced);
    expect(source.requestCount, 1);
    expect(source.lastGranted, HealthMetric.values.toSet());
    expect((await repository.getDay(today))!.activeCalories, 300);
  });

  test('completePermissions desativado não pede permissão', () async {
    final outcome = await service.completePermissions();

    expect(outcome, HealthSyncOutcome.skippedDisabled);
    expect(source.requestCount, 0);
  });

  test('disable desliga mantendo os dados', () async {
    await settings.saveHealthSyncEnabled(true);
    source.days = [DailyHealthData(day: today, steps: 1500)];
    await service.syncRecent();

    await service.disable();

    expect(await settings.getHealthSyncEnabled(), isFalse);
    expect((await repository.getDay(today))!.steps, 1500);
  });
}
