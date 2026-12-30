import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nutrinutri/core/db/app_database.dart';
import 'package:nutrinutri/core/providers.dart';
import 'package:nutrinutri/core/services/device_id_service.dart';
import 'package:nutrinutri/core/services/settings_service.dart';
import 'package:nutrinutri/features/health/application/health_providers.dart';
import 'package:nutrinutri/features/health/data/health_data_source.dart';
import 'package:nutrinutri/features/health/data/health_repository.dart';
import 'package:nutrinutri/features/health/domain/daily_health_data.dart';
import 'package:nutrinutri/features/health/presentation/widgets/health_settings_tile.dart';
import 'package:nutrinutri/l10n/generated/app_localizations.dart';

import 'fakes.dart';

void main() {
  late AppDatabase db;
  late DeviceIdService deviceId;
  late SettingsService settings;
  late HealthRepository repository;
  late FakeHealthDataSource source;

  final date = DateTime(2026, 12, 30);
  final l10n = lookupAppLocalizations(const Locale('pt'));

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    deviceId = DeviceIdService(db);
    settings = SettingsService(db, deviceId);
    repository = HealthRepository(db, deviceId);
    source = FakeHealthDataSource();
  });

  tearDown(() => db.close());

  Widget app() {
    return ProviderScope(
      overrides: [
        appDatabaseProvider.overrideWithValue(db),
        deviceIdServiceProvider.overrideWithValue(deviceId),
        settingsServiceProvider.overrideWithValue(settings),
        healthDataSourceProvider.overrideWithValue(source),
      ],
      child: MaterialApp(
        locale: const Locale('pt'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const Scaffold(
          body: SingleChildScrollView(child: HealthSettingsTile()),
        ),
      ),
    );
  }

  testWidgets('mostra indisponível quando não há Health Connect', (
    tester,
  ) async {
    source.availabilityValue = HealthAvailability.unavailable;
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();

    expect(find.text(l10n.healthUnavailable), findsOneWidget);
    expect(find.byType(SwitchListTile), findsNothing);
  });

  testWidgets('precisa atualizar chama instalar', (tester) async {
    source.availabilityValue = HealthAvailability.updateRequired;
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();

    await tester.tap(find.text(l10n.healthInstallUpdate));
    await tester.pumpAndSettle();
    expect(source.installCount, 1);
  });

  testWidgets('switch desligado pede permissão e ativa', (tester) async {
    source.granted = {};
    source.requestResult = HealthMetric.values.toSet();
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();

    await tester.tap(find.byType(SwitchListTile));
    await tester.pumpAndSettle();

    expect(source.requestCount, 1);
    expect(await settings.getHealthSyncEnabled(), isTrue);
    expect(find.text(l10n.healthConnected), findsOneWidget);
  });

  testWidgets('switch ligado desliga mantendo os dados', (tester) async {
    await settings.saveHealthSyncEnabled(true);
    source.granted = HealthMetric.values.toSet();
    await repository.replaceRange(
      date,
      date,
      [DailyHealthData(day: date, steps: 1500)],
      written: HealthMetric.values.toSet(),
    );
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();

    await tester.tap(find.byType(SwitchListTile));
    await tester.pumpAndSettle();

    expect(await settings.getHealthSyncEnabled(), isFalse);
    expect((await repository.getDay(date))!.steps, 1500);
  });

  testWidgets('permissões parciais mostram contagem e completar permissões', (
    tester,
  ) async {
    await settings.saveHealthSyncEnabled(true);
    source.granted = {HealthMetric.steps};
    source.requestResult = HealthMetric.values.toSet();
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();

    expect(find.text(l10n.healthPartialPermissions('1', '7')), findsWidgets);
    await tester.tap(find.text(l10n.healthCompletePermissions));
    await tester.pumpAndSettle();

    expect(source.requestCount, 1);
    expect(find.text(l10n.healthConnected), findsOneWidget);
  });

  testWidgets('sincronizar agora lê os dias', (tester) async {
    await settings.saveHealthSyncEnabled(true);
    source.granted = HealthMetric.values.toSet();
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();

    await tester.tap(find.text(l10n.healthSyncNow));
    await tester.pumpAndSettle();

    expect(source.readCount, 1);
  });

  testWidgets('mostra último erro salvo', (tester) async {
    await settings.saveHealthSyncEnabled(true);
    await settings.saveHealthLastSyncError('falha de teste');
    source.granted = HealthMetric.values.toSet();
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();

    expect(find.textContaining('falha de teste'), findsOneWidget);
  });

  testWidgets('abrir Health Connect chama a fonte', (tester) async {
    await settings.saveHealthSyncEnabled(true);
    source.granted = HealthMetric.values.toSet();
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();

    await tester.tap(find.text(l10n.healthOpenHealthConnect));
    await tester.pumpAndSettle();

    expect(source.openSettingsCount, 1);
  });
}
