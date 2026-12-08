import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nutrinutri/core/domain/nutrition_metric.dart';
import 'package:nutrinutri/features/diary/domain/diary_entry.dart';
import 'package:nutrinutri/features/logging/presentation/models/ingredient_draft.dart';
import 'package:nutrinutri/features/logging/presentation/widgets/entry_form.dart';
import 'package:nutrinutri/l10n/generated/app_localizations.dart';

void main() {
  testWidgets('mostra um campo de gramas por ingrediente em pt-BR', (
    tester,
  ) async {
    final name = TextEditingController();
    final metrics = {
      for (final type in NutritionMetricType.values)
        type: TextEditingController(),
    };
    final drafts = [
      IngredientDraft(
        IngredientEstimate(
          name: 'Arroz',
          grams: 120,
          metrics: const {NutritionMetricType.calories: 156},
        ),
      ),
      IngredientDraft(
        IngredientEstimate(
          name: 'Feijão',
          grams: 80,
          metrics: const {NutritionMetricType.calories: 90},
        ),
      ),
    ];

    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('pt'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: SingleChildScrollView(
            child: EntryForm(
              nameController: name,
              metricControllers: metrics,
              ingredientDrafts: drafts,
              selectedIcon: 'restaurant',
              selectedDate: DateTime(2026, 12, 7),
              selectedTime: const TimeOfDay(hour: 12, minute: 0),
              onIconChanged: (_) {},
              onPickDate: () {},
              onPickTime: () {},
            ),
          ),
        ),
      ),
    );

    expect(find.text('Ingredientes'), findsOneWidget);
    expect(find.text('Arroz (g)'), findsOneWidget);
    expect(find.text('Feijão (g)'), findsOneWidget);

    name.dispose();
    for (final controller in metrics.values) {
      controller.dispose();
    }
    for (final draft in drafts) {
      draft.dispose();
    }
  });

  testWidgets('não mostra seção de ingredientes em exercício', (tester) async {
    final name = TextEditingController();
    final metrics = {
      for (final type in NutritionMetricType.values)
        type: TextEditingController(),
    };
    final drafts = [
      IngredientDraft(
        IngredientEstimate(
          name: 'Arroz',
          grams: 120,
          metrics: const {NutritionMetricType.calories: 156},
        ),
      ),
    ];

    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('pt'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: SingleChildScrollView(
            child: EntryForm(
              nameController: name,
              metricControllers: metrics,
              ingredientDrafts: drafts,
              isExercise: true,
              selectedIcon: 'directions_run',
              selectedDate: DateTime(2026, 12, 7),
              selectedTime: const TimeOfDay(hour: 12, minute: 0),
              onIconChanged: (_) {},
              onPickDate: () {},
              onPickTime: () {},
            ),
          ),
        ),
      ),
    );

    expect(find.text('Ingredientes'), findsNothing);
    expect(find.text('Arroz (g)'), findsNothing);

    name.dispose();
    for (final controller in metrics.values) {
      controller.dispose();
    }
    for (final draft in drafts) {
      draft.dispose();
    }
  });

  testWidgets('campos numéricos ficam em duas colunas em largura de celular', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final name = TextEditingController();
    final metrics = {
      for (final type in NutritionMetricType.values)
        type: TextEditingController(),
    };
    final drafts = [
      IngredientDraft(
        IngredientEstimate(
          name: 'Arroz',
          grams: 120,
          metrics: const {NutritionMetricType.calories: 156},
        ),
      ),
      IngredientDraft(
        IngredientEstimate(
          name: 'Feijão',
          grams: 80,
          metrics: const {NutritionMetricType.calories: 90},
        ),
      ),
    ];

    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('pt'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: SingleChildScrollView(
            child: EntryForm(
              nameController: name,
              metricControllers: metrics,
              ingredientDrafts: drafts,
              selectedIcon: 'restaurant',
              selectedDate: DateTime(2026, 12, 7),
              selectedTime: const TimeOfDay(hour: 12, minute: 0),
              onIconChanged: (_) {},
              onPickDate: () {},
              onPickTime: () {},
            ),
          ),
        ),
      ),
    );

    final arroz = tester.getTopLeft(find.text('Arroz (g)'));
    final feijao = tester.getTopLeft(find.text('Feijão (g)'));
    expect(arroz.dy, feijao.dy);
    expect(arroz.dx, lessThan(feijao.dx));

    final calorias = tester.getTopLeft(find.text('Calorias'));
    final carboidratos = tester.getTopLeft(find.text('Carboidratos (g)'));
    expect(calorias.dy, carboidratos.dy);
    expect(calorias.dx, lessThan(carboidratos.dx));

    name.dispose();
    for (final controller in metrics.values) {
      controller.dispose();
    }
    for (final draft in drafts) {
      draft.dispose();
    }
  });
}
