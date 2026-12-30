import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nutrinutri/core/db/app_database.dart';
import 'package:nutrinutri/core/providers.dart';
import 'package:nutrinutri/core/services/device_id_service.dart';
import 'package:nutrinutri/core/services/settings_service.dart';
import 'package:nutrinutri/features/workouts/application/workout_plans_provider.dart';
import 'package:nutrinutri/features/workouts/data/workout_repository.dart';
import 'package:nutrinutri/features/workouts/domain/workout_plan.dart';
import 'package:nutrinutri/features/workouts/presentation/workout_list_page.dart';
import 'package:nutrinutri/l10n/generated/app_localizations.dart';

final fichaB = WorkoutPlanRecord(
  plan: const WorkoutPlan(
    id: 'ficha-b',
    title: 'Ficha B — Pernas A',
    instructor: 'Prof. Carolina',
    weekdays: {1, 2, 3, 4, 5, 6},
    focus: 'Desenvolver quadríceps.',
    exercises: [
      WorkoutExercise(
        id: 'ficha-b::leg-press',
        name: 'Leg press 45°',
        sets: [
          WorkoutSetPrescription(reps: 12, weightKg: 0),
          WorkoutSetPrescription(reps: 12, weightKg: 0),
          WorkoutSetPrescription(reps: 12, weightKg: 0),
        ],
      ),
      WorkoutExercise(
        id: 'ficha-b::mesa-flexora',
        name: 'Mesa flexora',
        sets: [WorkoutSetPrescription(reps: 12, weightKg: 0)],
      ),
      WorkoutExercise(
        id: 'ficha-b::panturrilha',
        name: 'Panturrilha sentada',
        sets: [WorkoutSetPrescription(reps: 15, weightKg: 0)],
      ),
    ],
  ),
);

const calisPush = WorkoutPlanRecord(
  plan: WorkoutPlan(
    id: 'calistenia-push',
    title: 'Calistenia — Push',
    category: WorkoutCategory.calisthenics,
    weekdays: {2},
    exercises: [
      WorkoutExercise(
        id: 'calistenia-push::flexao-tradicional',
        name: 'Flexão tradicional',
        sets: [WorkoutSetPrescription(reps: 10, weightKg: 0)],
      ),
    ],
  ),
);

const boulder = WorkoutPlanRecord(
  plan: WorkoutPlan(
    id: 'boulder',
    title: 'Boulder',
    category: WorkoutCategory.calisthenics,
    weekdays: {1, 3, 5},
    focus: 'Escalada em bloco.',
    exercises: [],
  ),
);

void main() {
  late AppDatabase db;
  late SettingsService settings;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    settings = SettingsService(db, DeviceIdService(db));
  });

  tearDown(() => db.close());

  Widget app({List<WorkoutPlanRecord> plans = const []}) {
    return ProviderScope(
      overrides: [
        workoutPlansProvider.overrideWith((ref) => plans),
        settingsServiceProvider.overrideWithValue(settings),
      ],
      child: MaterialApp(
        locale: const Locale('pt'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: const WorkoutListPage(),
      ),
    );
  }

  testWidgets('aba Treinos mostra fichas e botão iniciar', (tester) async {
    await tester.pumpWidget(app(plans: [fichaB]));
    await tester.pumpAndSettle();

    expect(find.text('Ficha B — Pernas A'), findsOneWidget);
    expect(find.text('Prof. Carolina'), findsOneWidget);
    expect(find.text('3 exercícios'), findsOneWidget);
    expect(find.text('Iniciar treino'), findsOneWidget);
  });

  testWidgets('ficha sem execução mostra "Nunca executada"', (tester) async {
    await tester.pumpWidget(app(plans: [fichaB]));
    await tester.pumpAndSettle();

    expect(find.text('Nunca executada'), findsOneWidget);
  });

  testWidgets('ficha com execução mostra a data', (tester) async {
    await tester.pumpWidget(
      app(
        plans: [
          WorkoutPlanRecord(
            plan: fichaB.plan,
            lastFinishedAt: DateTime(2026, 12, 8),
          ),
        ],
      ),
    );
    await tester.pumpAndSettle();

    expect(find.textContaining('08/12/2026'), findsOneWidget);
  });

  testWidgets('alterna entre Academia e Calistenia sem perder fichas', (
    tester,
  ) async {
    await tester.pumpWidget(app(plans: [fichaB, calisPush]));
    await tester.pumpAndSettle();

    expect(find.text('Ficha B — Pernas A'), findsOneWidget);
    expect(find.text('Calistenia — Push'), findsNothing);

    await tester.tap(find.text('Calistenia'));
    await tester.pumpAndSettle();

    expect(find.text('Calistenia — Push'), findsOneWidget);
    expect(find.text('Ficha B — Pernas A'), findsNothing);
    expect(await settings.getWorkoutCategory(), 'calisthenics');

    await tester.tap(find.text('Academia'));
    await tester.pumpAndSettle();

    expect(find.text('Ficha B — Pernas A'), findsOneWidget);
    expect(find.text('Calistenia — Push'), findsNothing);
    expect(await settings.getWorkoutCategory(), 'gym');
  });

  testWidgets('boulder aparece na calistenia como sessão livre', (
    tester,
  ) async {
    await tester.pumpWidget(app(plans: [fichaB, calisPush, boulder]));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Calistenia'));
    await tester.pumpAndSettle();

    expect(find.text('Boulder'), findsOneWidget);
    expect(find.textContaining('Sessão livre'), findsOneWidget);
  });

  testWidgets('reabre na rotina salva', (tester) async {
    await settings.saveWorkoutCategory('calisthenics');
    await tester.pumpWidget(app(plans: [fichaB, calisPush]));
    await tester.pumpAndSettle();

    expect(find.text('Calistenia — Push'), findsOneWidget);
    expect(find.text('Ficha B — Pernas A'), findsNothing);
  });
}
