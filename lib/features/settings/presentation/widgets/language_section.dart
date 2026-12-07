import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:nutrinutri/l10n/generated/app_localizations.dart';

/// Lets the user override the UI language. The change is applied and persisted
/// immediately (not by the page's Save button), because it rebuilds the whole
/// MaterialApp.
class LanguageSection extends StatelessWidget {
  const LanguageSection({
    super.key,
    required this.languageCode,
    required this.onChanged,
  });

  /// 'en', 'pt', or null to follow the system locale.
  final String? languageCode;
  final ValueChanged<String?> onChanged;

  /// Sentinel for "follow the system locale"; DropdownButton needs a non-null
  /// value to render the selected item instead of an empty field.
  static const _systemValue = 'system';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            l10n.languageSectionTitle,
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
        const Gap(16),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: InputDecorator(
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: languageCode ?? _systemValue,
                isExpanded: true,
                items: [
                  DropdownMenuItem<String>(
                    value: _systemValue,
                    child: Text(l10n.languageSystem),
                  ),
                  DropdownMenuItem<String>(
                    value: 'en',
                    child: Text(l10n.languageEnglish),
                  ),
                  DropdownMenuItem<String>(
                    value: 'pt',
                    child: Text(l10n.languagePortuguese),
                  ),
                ],
                onChanged: (value) =>
                    onChanged(value == _systemValue ? null : value),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
