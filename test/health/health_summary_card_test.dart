import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nutrinutri/core/db/app_database.dart';
import 'package:nutrinutri/core/providers.dart';
import 'package:nutrinutri/core/services/device_id_service.dart';
import 'package:nutrinutri/core/services/settings_service.dart';
import 'package:nutrinutri/features/dashboard/presentation/dashboard_providers.dart';
import 'package:nutrinutri/features/health/application/health_providers.dart';
import 'package:nutrinutri/features/health/data/health_data_source.dart';
import 'package:nutrinutri/features/health/data/health_repository.dart';
import 'package:nutrinutri/features/health/domain/daily_health_data.dart';
import 'package:nutrinutri/features/health/presentation/widgets/health_summary_card.dart';
import 'package:nutrinutri/l10n/generated/app_localizations.dart';

import 'fakes.dart';

void main() {
  late AppDatabase db;
  late DeviceIdService deviceId;
  late SettingsService settings;
  late HealthRepository repository;
  late FakeHealthDataSource source;

  final date = DateTime(2026, 12, 30, 15);
  final l10n = lookupAppLocalizations(const Locale('pt'));

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    deviceId = DeviceIdService(db);
    settings = SettingsService(db, deviceId);
    repository = HealthRepository(db, deviceId);
    source = FakeHealthDataSource();
  });

  tearDown(() => db.close());

  Future<void> seedDay(DailyHealthData data) async {
    await repository.replaceRange(
      data.day,
      data.day,
      [data],
      written: HealthMetric.values.toSet(),
    );
  }

  Widget app({Map<String, double>? summary}) {
    return ProviderScope(
      overrides: [
        appDatabaseProvider.overrideWithValue(db),
        deviceIdServiceProvider.overrideWithValue(deviceId),
        settingsServiceProvider.overrideWithValue(settings),
        healthDataSourceProvider.overrideWithValue(source),
        dailySummaryProvider(
          date,
        ).overrideWith((ref) async => summary ?? const {}),
      ],
      child: MaterialApp(
        locale: const Locale('pt'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: HealthSummaryCard(date: date),
          ),
        ),
      ),
    );
  }

  testWidgets('mostra aviso quando o Health Connect está indisponível', (
    tester,
  ) async {
    source.availabilityValue = HealthAvailability.unavailable;
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();

    expect(find.text(l10n.healthCardTitle), findsOneWidget);
    expect(find.text(l10n.healthUnavailable), findsOneWidget);
  });

  testWidgets('pede atualização quando o Health Connect precisa atualizar', (
    tester,
  ) async {
    source.availabilityValue = HealthAvailability.updateRequired;
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();

    expect(find.text(l10n.healthUpdateRequired), findsOneWidget);
    await tester.tap(find.text(l10n.healthInstallUpdate));
    await tester.pumpAndSettle();
    expect(source.installCount, 1);
  });

  testWidgets('desativado mostra conectar e ativa ao tocar', (tester) async {
    source.granted = {};
    source.requestResult = HealthMetric.values.toSet();
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();

    expect(find.text(l10n.healthDisabledBody), findsOneWidget);
    await tester.tap(find.text(l10n.healthConnectButton));
    await tester.pumpAndSettle();

    expect(source.requestCount, 1);
    expect(await settings.getHealthSyncEnabled(), isTrue);
  });

  testWidgets('ativado sem dados no dia mostra mensagem e sincroniza', (
    tester,
  ) async {
    await settings.saveHealthSyncEnabled(true);
    source.granted = HealthMetric.values.toSet();
    source.days = const [];
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();

    expect(find.text(l10n.healthNoDataForDay), findsOneWidget);
    await tester.tap(find.text(l10n.healthSyncNow));
    await tester.pumpAndSettle();
    expect(source.readCount, 1);
  });

  testWidgets('mostra energias, passos, FC e sono do dia', (tester) async {
    await settings.saveHealthSyncEnabled(true);
    source.granted = HealthMetric.values.toSet();
    await seedDay(
      DailyHealthData(
        day: date,
        activeCalories: 520,
        basalCalories: 1600,
        totalCalories: 2120,
        steps: 8432,
        avgHeartRate: 71,
        restingHeartRate: 58,
        sleepMinutes: 452,
      ),
    );
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();

    expect(find.text(l10n.healthActiveCalories), findsOneWidget);
    expect(find.text('520 kcal'), findsOneWidget);
    expect(find.text('1.600 kcal'), findsOneWidget);
    expect(find.text('2.120 kcal'), findsOneWidget);
    expect(find.text('8.432'), findsOneWidget);
    expect(find.text('71 bpm'), findsOneWidget);
    expect(find.text('58 bpm'), findsOneWidget);
    expect(find.text('7h 32min'), findsOneWidget);
    expect(find.text(l10n.healthBudgetFromWorkout('600')), findsNothing);
  });

  testWidgets('mostra nota quando o treino manual é maior que as ativas', (
    tester,
  ) async {
    await settings.saveHealthSyncEnabled(true);
    source.granted = HealthMetric.values.toSet();
    await seedDay(
      DailyHealthData(day: date, activeCalories: 300, steps: 5000),
    );
    await tester.pumpWidget(
      app(summary: const {'manualCaloriesBurned': 600}),
    );
    await tester.pumpAndSettle();

    expect(find.text(l10n.healthBudgetFromWorkout('600')), findsOneWidget);
  });

  testWidgets('erro com dados antigos mantém métricas e mostra aviso', (
    tester,
  ) async {
    await settings.saveHealthSyncEnabled(true);
    source.granted = HealthMetric.values.toSet();
    await settings.saveHealthLastSyncError('tempo esgotado');
    await seedDay(DailyHealthData(day: date, steps: 4321));
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();

    expect(find.text('4.321'), findsOneWidget);
    expect(find.textContaining('tempo esgotado'), findsOneWidget);
    expect(find.text(l10n.healthRetry), findsOneWidget);
  });

  testWidgets('permissões parciais ocultam métricas nulas e completam', (
    tester,
  ) async {
    await settings.saveHealthSyncEnabled(true);
    source.granted = {HealthMetric.steps};
    source.requestResult = HealthMetric.values.toSet();
    await seedDay(DailyHealthData(day: date, steps: 1234));
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();

    expect(find.text(l10n.healthPartialPermissions('1', '7')), findsOneWidget);
    expect(find.text('1.234'), findsOneWidget);
    expect(find.text(l10n.healthActiveCalories), findsNothing);

    source.days = [
      DailyHealthData(day: date, steps: 2345, activeCalories: 300),
    ];
    await tester.tap(find.text(l10n.healthCompletePermissions));
    await tester.pumpAndSettle();

    expect(source.requestCount, 1);
    expect(find.text('2.345'), findsOneWidget);
    expect(find.text('300 kcal'), findsOneWidget);
    expect(find.text(l10n.healthPartialPermissions('1', '7')), findsNothing);
  });
}
