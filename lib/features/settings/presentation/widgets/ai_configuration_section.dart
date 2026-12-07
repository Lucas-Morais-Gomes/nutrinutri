import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:nutrinutri/features/settings/domain/ai_model_info.dart';
import 'package:nutrinutri/features/settings/domain/ai_provider.dart';
import 'package:nutrinutri/l10n/generated/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';

class AIConfigurationSection extends StatelessWidget {
  const AIConfigurationSection({
    super.key,
    required this.apiKeyController,
    required this.customModelController,
    required this.customFallbackModelController,
    required this.customBaseUrlController,
    required this.nutritionistInstructionsController,
    required this.trainerInstructionsController,
    required this.selectedProvider,
    required this.selectedModel,
    this.fallbackModel,
    required this.availableModels,
    required this.onProviderChanged,
    required this.onModelChanged,
    required this.onFallbackModelChanged,
  });
  final TextEditingController apiKeyController;
  final TextEditingController customModelController;
  final TextEditingController customFallbackModelController;
  final TextEditingController customBaseUrlController;
  final TextEditingController nutritionistInstructionsController;
  final TextEditingController trainerInstructionsController;
  final String selectedProvider;
  final String selectedModel;
  final String? fallbackModel;
  final List<AIModelInfo> availableModels;
  final ValueChanged<String?> onProviderChanged;
  final ValueChanged<String?> onModelChanged;
  final ValueChanged<String?> onFallbackModelChanged;

  AiProviderInfo get _provider => providerById(selectedProvider);

  Future<void> _openApiKeysPage(BuildContext context) async {
    final apiKeyUrl = _provider.apiKeyUrl;
    if (apiKeyUrl == null) return;
    final url = Uri.parse(apiKeyUrl);
    final launched = await launchUrl(url, mode: LaunchMode.externalApplication);
    if (!launched && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.of(context).settingsCouldNotOpenBrowser(apiKeyUrl),
          ),
        ),
      );
    }
  }

  Color _accuracyColor(ColorScheme colorScheme, int accuracy) {
    if (accuracy >= 95) return Colors.green;
    if (accuracy >= 90) return Colors.orange;
    return colorScheme.error;
  }

  /// Extracts the dollar figure from a price label like "~$0.22 / 100 logs".
  /// Returns null when there's no number to color (e.g. "Varies").
  double? _parsePrice(String price) {
    final match = RegExp(r'\$([0-9]+(?:\.[0-9]+)?)').firstMatch(price);
    if (match == null) return null;
    return double.tryParse(match.group(1)!);
  }

  /// Red-yellow-green scale for price per 100 logs. Cheaper is greener.
  /// Null (unpriced/custom) keeps the neutral chip styling.
  Color? _priceColor(ColorScheme colorScheme, String price) {
    final value = _parsePrice(price);
    if (value == null) return null;
    if (value <= 0.30) return Colors.green;
    if (value <= 0.80) return Colors.orange;
    return colorScheme.error;
  }

  Widget _buildPriceChip(ColorScheme colorScheme, String price) {
    final color = _priceColor(colorScheme, price);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color == null
            ? colorScheme.primaryContainer
            : color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        price,
        style: TextStyle(
          fontSize: 12,
          color: color ?? colorScheme.onPrimaryContainer,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildAccuracyBadge(
    BuildContext context,
    ColorScheme colorScheme,
    int accuracy,
  ) {
    final l10n = AppLocalizations.of(context);
    final color = _accuracyColor(colorScheme, accuracy);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.track_changes, size: 12, color: color),
          const Gap(4),
          Text(
            l10n.settingsAccuracy(accuracy.toString()),
            style: TextStyle(
              fontSize: 12,
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildModelTile(BuildContext context, AIModelInfo model) {
    final colorScheme = Theme.of(context).colorScheme;
    final accuracy = model.accuracy;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  model.name,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
              const Gap(8),
              _buildPriceChip(colorScheme, model.price),
            ],
          ),
          if (accuracy != null) ...[
            const Gap(4),
            _buildAccuracyBadge(context, colorScheme, accuracy),
          ],
          const Gap(4),
          Text(
            model.description,
            style: TextStyle(fontSize: 13, color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }

  List<DropdownMenuItem<String>> _buildModelItems(
    BuildContext context, {
    required bool includeNone,
  }) {
    final items = <DropdownMenuItem<String>>[];

    if (includeNone) {
      items.add(
        DropdownMenuItem<String>(
          value: null,
          child: Text(AppLocalizations.of(context).none),
        ),
      );
    }

    items.addAll(
      availableModels.map(
        (model) => DropdownMenuItem<String>(
          value: model.id,
          child: _buildModelTile(context, model),
        ),
      ),
    );
    return items;
  }

  List<Widget> _buildSelectedItems(
    BuildContext context, {
    required bool includeNone,
  }) {
    final items = <Widget>[];

    if (includeNone) {
      items.add(
        Align(
          alignment: Alignment.centerLeft,
          child: Text(AppLocalizations.of(context).none),
        ),
      );
    }

    items.addAll(
      availableModels.map(
        (model) => Align(
          alignment: Alignment.centerLeft,
          child: Text(
            model.name,
            style: const TextStyle(fontWeight: FontWeight.normal),
          ),
        ),
      ),
    );
    return items;
  }

  Widget _buildProviderDropdown(BuildContext context) {
    return InputDecorator(
      decoration: InputDecoration(
        labelText: AppLocalizations.of(context).settingsAiProvider,
        border: const OutlineInputBorder(),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: selectedProvider,
          isExpanded: true,
          items: kAiProviders
              .map(
                (provider) => DropdownMenuItem<String>(
                  value: provider.id,
                  child: Text(provider.name),
                ),
              )
              .toList(),
          onChanged: onProviderChanged,
        ),
      ),
    );
  }

  Widget _buildModelDropdown({
    required BuildContext context,
    required String label,
    required String? value,
    required ValueChanged<String?> onChanged,
    String? helperText,
    String? hintText,
    bool includeNone = false,
  }) {
    return InputDecorator(
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        helperText: helperText,
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          itemHeight: null,
          hint: hintText != null ? Text(hintText) : null,
          items: _buildModelItems(context, includeNone: includeNone),
          selectedItemBuilder: (_) {
            return _buildSelectedItems(context, includeNone: includeNone);
          },
          onChanged: onChanged,
        ),
      ),
    );
  }

  /// OpenRouter's rich preset dropdowns (+ custom model text fields).
  List<Widget> _buildPresetModelFields(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return [
      _buildModelDropdown(
        context: context,
        label: l10n.settingsAiModel,
        value: selectedModel,
        onChanged: onModelChanged,
      ),
      if (selectedModel == 'custom') ...[
        const Gap(8),
        TextField(
          controller: customModelController,
          decoration: InputDecoration(
            labelText: l10n.settingsCustomModelId,
            border: const OutlineInputBorder(),
            hintText: l10n.settingsModelIdExample,
          ),
        ),
      ],
      const Gap(16),
      _buildModelDropdown(
        context: context,
        label: l10n.settingsFallbackModelOptional,
        helperText: l10n.settingsFallbackModelHelper,
        hintText: l10n.none,
        value: fallbackModel,
        includeNone: true,
        onChanged: onFallbackModelChanged,
      ),
      if (fallbackModel == 'custom') ...[
        const Gap(8),
        TextField(
          controller: customFallbackModelController,
          decoration: InputDecoration(
            labelText: l10n.settingsCustomFallbackModelId,
            border: const OutlineInputBorder(),
            hintText: l10n.settingsModelIdExample,
          ),
        ),
      ],
    ];
  }

  /// Free-text model id fields used by every non-OpenRouter provider.
  List<Widget> _buildFreeTextModelFields(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final suggested = _provider.suggestedModel;
    return [
      TextField(
        controller: customModelController,
        decoration: InputDecoration(
          labelText: l10n.settingsModelId,
          border: const OutlineInputBorder(),
          hintText: suggested.isEmpty
              ? l10n.settingsModelIdExampleSimple
              : suggested,
        ),
      ),
      const Gap(16),
      TextField(
        controller: customFallbackModelController,
        decoration: InputDecoration(
          labelText: l10n.settingsFallbackModelIdOptional,
          border: const OutlineInputBorder(),
          helperText: l10n.settingsFallbackModelHelper,
        ),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final provider = _provider;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.settingsAiConfiguration,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const Gap(16),
        Text(
          l10n.settingsAiConfigurationDescription,
          style: const TextStyle(color: Colors.grey),
        ),
        const Gap(16),
        _buildProviderDropdown(context),
        if (provider.isCustom) ...[
          const Gap(16),
          TextField(
            controller: customBaseUrlController,
            decoration: InputDecoration(
              labelText: l10n.settingsApiBaseUrl,
              border: const OutlineInputBorder(),
              hintText: l10n.settingsApiBaseUrlHint,
              helperText: l10n.settingsApiBaseUrlHelper,
            ),
            keyboardType: TextInputType.url,
          ),
        ],
        const Gap(16),
        TextField(
          controller: apiKeyController,
          decoration: InputDecoration(
            labelText: l10n.settingsApiKeyForProvider(provider.name),
            border: const OutlineInputBorder(),
            hintText: provider.keyHint,
          ),
          obscureText: true,
        ),
        if (apiKeyController.text.isEmpty) ...[
          if (provider.apiKeyUrl != null) ...[
            const Gap(8),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => _openApiKeysPage(context),
                icon: const Icon(Icons.open_in_new),
                label: Text(l10n.settingsGetApiKey),
              ),
            ),
          ],
        ] else ...[
          const Gap(16),
          ...(provider.id == kDefaultProviderId
              ? _buildPresetModelFields(context)
              : _buildFreeTextModelFields(context)),
        ],
        const Gap(16),
        TextField(
          controller: nutritionistInstructionsController,
          minLines: 3,
          maxLines: 8,
          keyboardType: TextInputType.multiline,
          decoration: InputDecoration(
            labelText: l10n.settingsNutritionistInstructionsOptional,
            border: const OutlineInputBorder(),
            alignLabelWithHint: true,
            helperText: l10n.settingsNutritionistInstructionsHelper,
            helperMaxLines: 4,
            hintText: l10n.settingsNutritionistInstructionsHint,
          ),
        ),
        const Gap(16),
        TextField(
          controller: trainerInstructionsController,
          minLines: 3,
          maxLines: 8,
          keyboardType: TextInputType.multiline,
          decoration: InputDecoration(
            labelText: l10n.settingsTrainerInstructionsOptional,
            border: const OutlineInputBorder(),
            alignLabelWithHint: true,
            helperText: l10n.settingsTrainerInstructionsHelper,
            helperMaxLines: 4,
            hintText: l10n.settingsTrainerInstructionsHint,
          ),
        ),
      ],
    );
  }
}
