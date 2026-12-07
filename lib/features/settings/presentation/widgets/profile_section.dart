import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:nutrinutri/core/domain/nutrition_metric.dart';
import 'package:nutrinutri/l10n/generated/app_localizations.dart';
import 'package:nutrinutri/l10n/metric_labels.dart';

final FilteringTextInputFormatter _decimalMetricFormatter =
    FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'));

class ProfileSection extends StatelessWidget {
  const ProfileSection({
    super.key,
    required this.ageController,
    required this.weightController,
    required this.heightController,
    required this.metricGoalControllers,
    required this.gender,
    required this.activityLevel,
    required this.onGenderChanged,
    required this.onActivityLevelChanged,
  });
  final TextEditingController ageController;
  final TextEditingController weightController;
  final TextEditingController heightController;
  final Map<NutritionMetricType, TextEditingController> metricGoalControllers;
  final String gender;
  final String activityLevel;
  final ValueChanged<String?> onGenderChanged;
  final ValueChanged<String?> onActivityLevelChanged;

  TextEditingController _controllerFor(NutritionMetricType metric) {
    return metricGoalControllers[metric]!;
  }

  Widget _buildMetricGoalField(
    AppLocalizations l10n,
    NutritionMetricType metric,
  ) {
    return SizedBox(
      width: 190,
      child: _NumericField(
        controller: _controllerFor(metric),
        labelText: '${metric.localizedLabel(l10n)} (${metric.unit})',
        allowDecimal: true,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final nonCalorieMetrics = NutritionMetricType.values
        .where((metric) => metric != NutritionMetricType.calories)
        .toList(growable: false);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.settingsPersonalProfile,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const Gap(16),
        Row(
          children: [
            Expanded(
              child: _NumericField(
                controller: ageController,
                labelText: l10n.settingsAge,
              ),
            ),
            const Gap(16),
            Expanded(
              child: _DropdownField<String>(
                labelText: l10n.settingsBiologicalSex,
                value: gender,
                items: [
                  DropdownMenuItem(
                    value: 'male',
                    child: Text(l10n.settingsMale),
                  ),
                  DropdownMenuItem(
                    value: 'female',
                    child: Text(l10n.settingsFemale),
                  ),
                ],
                onChanged: onGenderChanged,
              ),
            ),
          ],
        ),
        const Gap(16),
        Row(
          children: [
            Expanded(
              child: _NumericField(
                controller: weightController,
                labelText: l10n.settingsWeightKg,
                suffixText: 'kg',
              ),
            ),
            const Gap(16),
            Expanded(
              child: _NumericField(
                controller: heightController,
                labelText: l10n.settingsHeightCm,
                suffixText: 'cm',
              ),
            ),
          ],
        ),
        const Gap(16),
        _DropdownField<String>(
          labelText: l10n.settingsActivityLevel,
          value: activityLevel,
          items: [
            DropdownMenuItem(
              value: 'sedentary',
              child: Text(l10n.settingsActivitySedentary),
            ),
            DropdownMenuItem(
              value: 'light',
              child: Text(l10n.settingsActivityLight),
            ),
            DropdownMenuItem(
              value: 'moderate',
              child: Text(l10n.settingsActivityModerate),
            ),
            DropdownMenuItem(
              value: 'very_active',
              child: Text(l10n.settingsActivityActive),
            ),
            DropdownMenuItem(
              value: 'super_active',
              child: Text(l10n.settingsActivitySuperActive),
            ),
          ],
          onChanged: onActivityLevelChanged,
        ),
        const Gap(16),
        _NumericField(
          controller: _controllerFor(NutritionMetricType.calories),
          labelText: l10n.settingsDailyCalorieGoal,
          helperText: l10n.settingsAutoCalculatedHelper,
          allowDecimal: true,
        ),
        const Gap(16),
        Text(
          l10n.settingsMetricGoalsOptional,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const Gap(8),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: nonCalorieMetrics
              .map((metric) => _buildMetricGoalField(l10n, metric))
              .toList(growable: false),
        ),
      ],
    );
  }
}

class _DropdownField<T> extends StatelessWidget {
  const _DropdownField({
    required this.labelText,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  final String labelText;
  final T value;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?> onChanged;

  @override
  Widget build(BuildContext context) {
    return InputDecorator(
      decoration: InputDecoration(
        labelText: labelText,
        border: const OutlineInputBorder(),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<T>(
          value: value,
          isExpanded: true,
          items: items,
          onChanged: onChanged,
        ),
      ),
    );
  }
}

class _NumericField extends StatelessWidget {
  const _NumericField({
    required this.controller,
    required this.labelText,
    this.helperText,
    this.suffixText,
    this.allowDecimal = false,
  });

  final TextEditingController controller;
  final String labelText;
  final String? helperText;
  final String? suffixText;
  final bool allowDecimal;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: allowDecimal
          ? const TextInputType.numberWithOptions(decimal: true)
          : TextInputType.number,
      inputFormatters: allowDecimal ? [_decimalMetricFormatter] : null,
      decoration: InputDecoration(
        labelText: labelText,
        border: const OutlineInputBorder(),
        helperText: helperText,
        suffixText: suffixText,
      ),
    );
  }
}
