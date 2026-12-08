import 'package:flutter/widgets.dart';
import 'package:nutrinutri/core/domain/nutrition_metric.dart';
import 'package:nutrinutri/features/diary/domain/diary_entry.dart';

/// Editable gram amount for one ingredient, keeping the original estimate so
/// every edit scales from the same reference instead of compounding.
class IngredientDraft {
  IngredientDraft(this.base)
    : gramsController = TextEditingController(text: _formatGrams(base.grams));

  final IngredientEstimate base;
  final TextEditingController gramsController;

  String get name => base.name;

  double? get parsedGrams {
    final raw = gramsController.text.trim().replaceAll(',', '.');
    if (raw.isEmpty) return null;
    final value = double.tryParse(raw);
    if (value == null || !value.isFinite || value < 0) return null;
    return value;
  }

  IngredientEstimate get currentEstimate =>
      base.scaledTo(parsedGrams ?? base.grams);

  void dispose() => gramsController.dispose();
}

/// Sums the current portion of every draft. Callers must skip this while any
/// field is empty so the totals are not wiped mid-typing.
Map<NutritionMetricType, double> totalsForDrafts(
  Iterable<IngredientDraft> drafts,
) {
  return sumIngredientMetrics(drafts.map((draft) => draft.currentEstimate));
}

String _formatGrams(double value) {
  if (value == value.roundToDouble()) return value.round().toString();
  return value.toStringAsFixed(1);
}
