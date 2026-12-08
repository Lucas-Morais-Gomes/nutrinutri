import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nutrinutri/core/domain/nutrition_metric.dart';
import 'package:nutrinutri/features/diary/domain/diary_entry.dart';
import 'package:nutrinutri/features/logging/presentation/add_entry_controller.dart';
import 'package:nutrinutri/features/logging/presentation/models/ingredient_draft.dart';

class AddEntryFormManager {
  AddEntryFormManager({required this.ref, required this.onStateChanged}) {
    nameController.addListener(_updateCalories);
    durationController.addListener(_updateCalories);
  }
  final WidgetRef ref;
  final VoidCallback onStateChanged;

  final descriptionController = TextEditingController();
  final nameController = TextEditingController();
  final metricControllers = {
    for (final metric in NutritionMetricType.values)
      metric: TextEditingController(),
  };
  final durationController = TextEditingController();
  final List<IngredientDraft> ingredientDrafts = [];
  int _calorieRequestToken = 0;

  TextEditingController get caloriesController =>
      metricControllers[NutritionMetricType.calories]!;

  void _updateCalories() async {
    final token = ++_calorieRequestToken;
    final state = ref.read(addEntryControllerProvider);
    if (state.type != EntryType.exercise) return;

    final name = nameController.text;
    final duration = int.tryParse(durationController.text);

    if (name.isNotEmpty && duration != null && duration > 0) {
      final calories = await ref
          .read(addEntryControllerProvider.notifier)
          .calculateExerciseCalories(name, duration);
      if (token == _calorieRequestToken && calories != null) {
        caloriesController.text = calories.toString();
      }
    }
  }

  void dispose() {
    descriptionController.dispose();
    nameController.dispose();
    for (final controller in metricControllers.values) {
      controller.dispose();
    }
    for (final draft in ingredientDrafts) {
      draft.dispose();
    }
    durationController.dispose();
  }

  void initializeWithEntry(DiaryEntry entry) {
    ref.read(addEntryControllerProvider.notifier).initializeWithEntry(entry);
    nameController.text = entry.name;
    _applyMetrics(entry);
    _setIngredients(entry.ingredients);
    durationController.text = entry.durationMinutes?.toString() ?? '';
    onStateChanged();
  }

  void initializeWithType(EntryType type, {DateTime? date}) {
    ref
        .read(addEntryControllerProvider.notifier)
        .initializeWithType(type, date: date);
    onStateChanged();
  }

  void autofill(DiaryEntry entry) {
    nameController.text = entry.name;
    _applyMetrics(entry);
    _setIngredients(entry.ingredients);
    durationController.text = entry.durationMinutes?.toString() ?? '';
    if (entry.icon != null) {
      ref.read(addEntryControllerProvider.notifier).updateIcon(entry.icon!);
    }
  }

  void _setIngredients(List<IngredientEstimate> ingredients) {
    for (final draft in ingredientDrafts) {
      draft.dispose();
    }
    ingredientDrafts
      ..clear()
      ..addAll(ingredients.map(IngredientDraft.new));
    for (final draft in ingredientDrafts) {
      draft.gramsController.addListener(_recalculateFromIngredients);
    }
  }

  void _recalculateFromIngredients() {
    if (ingredientDrafts.isEmpty) return;

    // An empty or invalid field falls back to the original grams inside
    // currentEstimate, so the totals always match what will be saved.
    final totals = totalsForDrafts(ingredientDrafts);
    for (final metric in NutritionMetricType.values) {
      metricControllers[metric]!.text = _formatMetric(totals[metric] ?? 0);
    }
    onStateChanged();
  }

  void _applyMetrics(DiaryEntry entry) {
    for (final metric in NutritionMetricType.values) {
      final value = entry.metricValue(metric);
      metricControllers[metric]!.text =
          (metric == NutritionMetricType.calories || value > 0)
          ? _formatMetric(value)
          : '';
    }
  }

  Future<void> addOptimistic() async {
    final state = ref.read(addEntryControllerProvider);
    if (descriptionController.text.isEmpty && state.image == null) {
      throw Exception('Please provide text or an image.');
    }

    await ref
        .read(addEntryControllerProvider.notifier)
        .addOptimistic(description: descriptionController.text);
  }

  Future<void> saveEntry(DiaryEntry? existingEntry) async {
    await ref
        .read(addEntryControllerProvider.notifier)
        .saveEntry(
          existingEntry: existingEntry,
          name: nameController.text,
          metricValues: {
            for (final entry in metricControllers.entries)
              entry.key: entry.value.text,
          },
          durationMinutes: durationController.text,
          ingredients: [
            for (final draft in ingredientDrafts)
              if (draft.currentEstimate.grams > 0) draft.currentEstimate,
          ],
        );
  }

  Future<void> deleteEntry(DiaryEntry entry) async {
    await ref.read(addEntryControllerProvider.notifier).deleteEntry(entry);
  }

  String _formatMetric(double value) {
    if (value == value.roundToDouble()) {
      return value.round().toString();
    }
    return value.toStringAsFixed(1);
  }
}
