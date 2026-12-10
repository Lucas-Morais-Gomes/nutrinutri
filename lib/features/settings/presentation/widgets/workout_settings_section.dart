import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:nutrinutri/features/settings/presentation/widgets/notification_settings_tile.dart';
import 'package:nutrinutri/l10n/generated/app_localizations.dart';

/// Workout preferences: default rest, vibration and sound at the end of rest.
class WorkoutSettingsSection extends StatelessWidget {
  const WorkoutSettingsSection({
    super.key,
    required this.restSeconds,
    required this.restVibration,
    required this.restSound,
    required this.onRestSecondsChanged,
    required this.onVibrationChanged,
    required this.onSoundChanged,
  });

  final int restSeconds;
  final bool restVibration;
  final String restSound;
  final ValueChanged<int> onRestSecondsChanged;
  final ValueChanged<bool> onVibrationChanged;
  final ValueChanged<String> onSoundChanged;

  static const _presets = [30, 45, 60, 90, 120];
  static const _customValue = -1;
  static const _sounds = ['none', 'beep', 'bell', 'system'];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final value = _presets.contains(restSeconds) ? restSeconds : _customValue;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            l10n.settingsWorkouts,
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
        const Gap(16),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: InputDecorator(
            decoration: InputDecoration(
              border: const OutlineInputBorder(),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 4,
              ),
              labelText: l10n.settingsRestSeconds,
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<int>(
                value: value,
                isExpanded: true,
                items: [
                  for (final seconds in _presets)
                    DropdownMenuItem(
                      value: seconds,
                      child: Text(l10n.settingsRestSecondsValue('$seconds')),
                    ),
                  DropdownMenuItem(
                    value: _customValue,
                    child: Text(l10n.settingsRestSecondsCustom),
                  ),
                ],
                onChanged: (selected) {
                  if (selected == null) return;
                  if (selected == _customValue) {
                    _askCustomSeconds(context);
                  } else {
                    onRestSecondsChanged(selected);
                  }
                },
              ),
            ),
          ),
        ),
        const Gap(8),
        SwitchListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 16),
          title: Text(l10n.settingsRestVibration),
          value: restVibration,
          onChanged: onVibrationChanged,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: InputDecorator(
            decoration: InputDecoration(
              border: const OutlineInputBorder(),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 4,
              ),
              labelText: l10n.settingsRestSound,
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: _sounds.contains(restSound) ? restSound : 'beep',
                isExpanded: true,
                items: [
                  DropdownMenuItem(
                    value: 'none',
                    child: Text(l10n.settingsRestSoundNone),
                  ),
                  DropdownMenuItem(
                    value: 'beep',
                    child: Text(l10n.settingsRestSoundBeep),
                  ),
                  DropdownMenuItem(
                    value: 'bell',
                    child: Text(l10n.settingsRestSoundBell),
                  ),
                  DropdownMenuItem(
                    value: 'system',
                    child: Text(l10n.settingsRestSoundSystem),
                  ),
                ],
                onChanged: (selected) {
                  if (selected != null) onSoundChanged(selected);
                },
              ),
            ),
          ),
        ),
        const Gap(12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            l10n.settingsRestBackgroundHint,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ),
        const Gap(16),
        const NotificationSettingsTile(),
      ],
    );
  }

  Future<void> _askCustomSeconds(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final controller = TextEditingController(text: '$restSeconds');
    final result = await showDialog<int>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.settingsRestSecondsDialogTitle),
        content: TextField(
          controller: controller,
          autofocus: true,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () {
              final value = int.tryParse(controller.text.trim());
              Navigator.of(context).pop(value);
            },
            child: Text(l10n.workoutsSave),
          ),
        ],
      ),
    );
    if (result != null && result > 0) {
      onRestSecondsChanged(result);
    }
  }
}
