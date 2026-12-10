import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nutrinutri/core/db/app_database.dart';
import 'package:nutrinutri/core/providers.dart';
import 'package:nutrinutri/core/services/device_id_service.dart';
import 'package:nutrinutri/core/services/settings_service.dart';
import 'package:nutrinutri/features/workouts/application/workout_session_controller.dart';
import 'package:nutrinutri/features/workouts/data/workout_repository.dart';
import 'package:nutrinutri/features/workouts/domain/workout_plan.dart';
import 'package:nutrinutri/features/workouts/presentation/active_workout_page.dart';
import 'package:nutrinutri/l10n/generated/app_localizations.dart';

import 'fake_rest_notifier.dart';
import 'fakes.dart';

const seedPlan = WorkoutPlan(
  id: 'ficha-b',
  title: 'Ficha B',
  weekdays: {1},
  exercises: [
    WorkoutExercise(
      id: 'remada',
      name: 'Remada alta',
      restSeconds: 60,
      met: 5,
      sets: [
        WorkoutSetPrescription(reps: 12, weightKg: 10),
        WorkoutSetPrescription(reps: 10, weightKg: 12.5),
      ],
    ),
  ],
);

void main() {
  late AppDatabase db;
  late FakeClock clock;
  late FakeRestNotifier rest;
  late FakeDiaryWriter diary;
  late ProviderContainer container;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    await WorkoutRepository(db).importSeed([seedPlan]);
    clock = FakeClock();
    rest = FakeRestNotifier();
    diary = FakeDiaryWriter();
    container = ProviderContainer(
      overrides: [
        appDatabaseProvider.overrideWithValue(db),
        clockProvider.overrideWithValue(clock),
        restNotifierProvider.overrideWithValue(rest),
        workoutDiaryWriterProvider.overrideWithValue(diary),
        settingsServiceProvider.overrideWithValue(
          SettingsService(db, DeviceIdService(db)),
        ),
      ],
    );
  });

  tearDown(() async {
    container.dispose();
    await db.close();
  });

  Widget app() {
    return UncontrolledProviderScope(
      container: container,
      child: MaterialApp(
        locale: const Locale('pt'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: const ActiveWorkoutPage(planId: 'ficha-b'),
      ),
    );
  }

  testWidgets('cabeçalho mostra o tempo total decorrido', (tester) async {
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();

    clock.value = DateTime(2026, 12, 10, 10, 0, 12);
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('00:00:12'), findsOneWidget);
  });

  testWidgets('marcar série mostra o anel de descanso e Pular o remove', (
    tester,
  ) async {
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('set-check-ficha-b::remada-0')));
    await tester.pumpAndSettle();

    expect(find.text('Descanso'), findsOneWidget);
    expect(find.text('Pular'), findsOneWidget);

    await tester.tap(find.text('Pular'));
    await tester.pumpAndSettle();

    expect(find.text('Descanso'), findsNothing);
  });

  testWidgets('editar série salva carga e repetições', (tester) async {
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('set-row-ficha-b::remada-0')));
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(const ValueKey('set-weight')), '20');
    await tester.enterText(find.byKey(const ValueKey('set-reps')), '10');
    await tester.tap(find.text('Salvar'));
    await tester.pumpAndSettle();

    expect(find.textContaining('20 kg'), findsWidgets);
  });

  testWidgets('toque na miniatura abre a prévia do exercício', (tester) async {
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();

    await tester.tap(
      find.byKey(const ValueKey('exercise-media-ficha-b::remada')),
    );
    await tester.pumpAndSettle();

    expect(find.text('Remada alta'), findsNWidgets(2));
    expect(find.text('2 séries'), findsOneWidget);
    expect(find.text('Fechar'), findsOneWidget);
  });

  testWidgets('finalizar mostra o resumo do treino', (tester) async {
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Finalizar treino'));
    await tester.pumpAndSettle();

    expect(find.text('Resumo do treino'), findsOneWidget);
    expect(find.textContaining('kcal'), findsOneWidget);
  });
}
