import 'dart:convert';

import 'package:nutrinutri/core/domain/nutrition_metric.dart';

class DiaryEntry {
  DiaryEntry({
    required this.id,
    required this.name,
    this.type = EntryType.food,
    Map<NutritionMetricType, double>? metrics,
    required this.timestamp,
    this.imagePath,
    this.icon,
    this.status = FoodEntryStatus.synced,
    this.description,
    this.durationMinutes,
    List<IngredientEstimate>? ingredients,
  }) : metrics = Map.unmodifiable(metrics ?? const {}),
       ingredients = List.unmodifiable(ingredients ?? const []);

  final String id;
  final String name;
  final EntryType type;
  final Map<NutritionMetricType, double> metrics;
  final DateTime timestamp;
  final String? imagePath;
  final String? icon;
  final FoodEntryStatus status;
  final String? description;
  final int? durationMinutes;
  final List<IngredientEstimate> ingredients;

  double metricValue(NutritionMetricType type) {
    return metrics[type] ?? 0;
  }

  double get calories => metricValue(NutritionMetricType.calories);
  double get protein => metricValue(NutritionMetricType.protein);
  double get carbs => metricValue(NutritionMetricType.carbs);
  double get fats => metricValue(NutritionMetricType.fats);
}

/// One component of a meal, with its portion and the nutrition it contributes
/// at that portion.
class IngredientEstimate {
  IngredientEstimate({
    required this.name,
    required this.grams,
    Map<NutritionMetricType, double>? metrics,
  }) : metrics = Map.unmodifiable(metrics ?? const {});

  final String name;
  final double grams;
  final Map<NutritionMetricType, double> metrics;

  /// Returns the same ingredient with [newGrams] and its metrics scaled by the
  /// portion change.
  IngredientEstimate scaledTo(double newGrams) {
    if (grams <= 0) {
      return IngredientEstimate(name: name, grams: newGrams, metrics: const {});
    }
    final factor = newGrams / grams;
    return IngredientEstimate(
      name: name,
      grams: newGrams,
      metrics: {
        for (final entry in metrics.entries) entry.key: entry.value * factor,
      },
    );
  }

  Map<String, Object?> toJson() {
    return {
      'name': name,
      'grams': grams,
      'metrics': {
        for (final entry in metrics.entries) entry.key.key: entry.value,
      },
    };
  }

  /// Reads one ingredient from an AI reply or from [decodeIngredients].
  /// Returns null when the item cannot be used, so the caller can fall back to
  /// the flat metrics.
  static IngredientEstimate? tryParse(Map<String, dynamic> json) {
    final name = (json['name'] ?? '').toString().trim();
    final grams = _asDouble(
      json['grams'] ?? json['gramas'] ?? json['weight_grams'],
    );
    if (name.isEmpty || grams == null || grams <= 0) return null;

    final rawMetrics = json['metrics'];
    final source = rawMetrics is Map ? rawMetrics : json;
    final metrics = metricsFrom(source);
    // A breakdown item without calories is treated as the provider returning a
    // partial entry; the whole list then falls back to the flat totals.
    if (!metrics.containsKey(NutritionMetricType.calories)) return null;
    if (!metrics.values.any((value) => value > 0)) return null;

    return IngredientEstimate(name: name, grams: grams, metrics: metrics);
  }

  /// Converts a metrics map (nested or flat) into typed values, accepting the
  /// provider's aliases (`kcal`, `carb`, `saturatedFats`, ...) and decimal
  /// commas.
  static Map<NutritionMetricType, double> metricsFrom(Map source) {
    final metrics = <NutritionMetricType, double>{};
    for (final entry in source.entries) {
      final key = entry.key;
      if (key is! String) continue;
      final type = NutritionMetricTypeX.fromKey(key);
      if (type == null) continue;
      final value = _asDouble(entry.value);
      if (value == null || !value.isFinite) continue;
      metrics[type] = value;
    }
    return metrics;
  }
}

/// Parses the AI's `ingredients` array. All items must be valid; otherwise the
/// whole list is discarded so totals never come from a partial breakdown.
List<IngredientEstimate> parseIngredientEstimates(Object? raw) {
  if (raw is! List || raw.isEmpty) return const [];

  final parsed = <IngredientEstimate>[];
  for (final item in raw) {
    if (item is! Map) return const [];
    final estimate = IngredientEstimate.tryParse(
      Map<String, dynamic>.from(item),
    );
    if (estimate == null) return const [];
    parsed.add(estimate);
  }
  return parsed;
}

/// Sums every ingredient's metrics. Calories is always present, mirroring the
/// flat metrics contract.
Map<NutritionMetricType, double> sumIngredientMetrics(
  Iterable<IngredientEstimate> ingredients,
) {
  final totals = <NutritionMetricType, double>{};
  for (final ingredient in ingredients) {
    for (final entry in ingredient.metrics.entries) {
      totals[entry.key] = (totals[entry.key] ?? 0) + entry.value;
    }
  }
  totals.putIfAbsent(NutritionMetricType.calories, () => 0);
  return totals;
}

String encodeIngredients(List<IngredientEstimate> ingredients) {
  return jsonEncode(
    ingredients.map((ingredient) => ingredient.toJson()).toList(),
  );
}

List<IngredientEstimate> decodeIngredients(String? raw) {
  if (raw == null || raw.trim().isEmpty) return const [];
  try {
    final decoded = jsonDecode(raw);
    if (decoded is! List) return const [];
    // Data already stored by us is decoded leniently: one unusable item must
    // not erase the rest of the meal. The AI reply stays all-or-nothing.
    final parsed = <IngredientEstimate>[];
    for (final item in decoded) {
      if (item is! Map) continue;
      final estimate = IngredientEstimate.tryParse(
        Map<String, dynamic>.from(item),
      );
      if (estimate != null) parsed.add(estimate);
    }
    return parsed;
  } on FormatException {
    return const [];
  }
}

double? _asDouble(Object? value) {
  if (value is num) return value.toDouble();
  if (value is String) return double.tryParse(value.replaceAll(',', '.'));
  return null;
}

enum EntryType { food, exercise }

enum FoodEntryStatus { synced, processing, failed, cancelled }
