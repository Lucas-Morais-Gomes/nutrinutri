import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:nutrinutri/core/providers.dart';
import 'package:nutrinutri/core/utils/platform_helper.dart';
import 'package:nutrinutri/features/workouts/application/workout_session_controller.dart';
import 'package:nutrinutri/l10n/generated/app_localizations.dart';

/// Notification permission is easy to deny when the app asks on first launch.
/// This tile shows the current state and lets the user grant it again without
/// reinstalling.
class NotificationSettingsTile extends ConsumerStatefulWidget {
  const NotificationSettingsTile({super.key});

  @override
  ConsumerState<NotificationSettingsTile> createState() =>
      _NotificationSettingsTileState();
}

class _NotificationSettingsTileState
    extends ConsumerState<NotificationSettingsTile>
    with WidgetsBindingObserver {
  bool? _enabled;
  bool? _exactAlarms;
  bool? _ignoringBattery;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    unawaited(_refresh());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // The user may have changed the permission in the system settings and come
    // back; refresh so the tile reflects the new state.
    if (state == AppLifecycleState.resumed) {
      unawaited(_refresh());
    }
  }

  Future<void> _refresh() async {
    final notifier = ref.read(restNotifierProvider);
    final enabled = await notifier.areNotificationsEnabled();
    final exact = await notifier.canScheduleExactAlarms();
    final battery = await notifier.isIgnoringBatteryOptimizations();
    if (!mounted) return;
    setState(() {
      _enabled = enabled;
      _exactAlarms = exact;
      _ignoringBattery = battery;
    });
  }

  Future<void> _run(Future<void> Function() action) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await action();
    } finally {
      if (mounted) setState(() => _busy = false);
    }
    await _refresh();
  }

  Future<void> _allow() async {
    final l10n = AppLocalizations.of(context);
    await _run(() async {
      final granted = await ref.read(restNotifierProvider).requestPermission();
      if (!granted && mounted) {
        await _showDeniedDialog(l10n);
      }
    });
  }

  Future<void> _allowExactAlarms() async {
    await _run(() async {
      await ref.read(restNotifierProvider).requestExactAlarms();
    });
  }

  Future<void> _allowBackground() async {
    await _run(() async {
      await ref.read(restNotifierProvider).requestIgnoreBatteryOptimizations();
    });
  }

  Future<void> _openSettings() async {
    await ref.read(restNotifierProvider).openNotificationSettings();
  }

  Future<void> _test() async {
    final l10n = AppLocalizations.of(context);
    final settings = ref.read(settingsServiceProvider);
    final sound = await settings.getRestSound();
    final vibration = await settings.getRestVibration();
    await ref
        .read(restNotifierProvider)
        .schedule(
          endsAt: DateTime.now().add(const Duration(seconds: 5)),
          sound: sound,
          vibration: vibration,
          title: l10n.settingsNotificationsTestTitle,
          body: l10n.settingsNotificationsTestBody,
        );
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l10n.settingsNotificationsTestSent)));
  }

  Future<void> _showDeniedDialog(AppLocalizations l10n) {
    return showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.settingsNotificationsDeniedTitle),
        content: Text(l10n.settingsNotificationsDeniedBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () {
              Navigator.of(dialogContext).pop();
              unawaited(_openSettings());
            },
            child: Text(l10n.settingsNotificationsOpenSettings),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!PlatformHelper.isMobile) return const SizedBox.shrink();

    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final enabled = _enabled;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.settingsNotifications,
                      style: theme.textTheme.titleSmall,
                    ),
                    const Gap(2),
                    Text(
                      enabled == null
                          ? l10n.settingsNotificationsChecking
                          : enabled
                          ? l10n.settingsNotificationsEnabled
                          : l10n.settingsNotificationsDisabled,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: enabled == null
                            ? colors.onSurfaceVariant
                            : enabled
                            ? Colors.green.shade700
                            : colors.error,
                      ),
                    ),
                  ],
                ),
              ),
              if (enabled == false)
                FilledButton.tonal(
                  onPressed: _busy ? null : _allow,
                  child: Text(l10n.settingsNotificationsAllow),
                )
              else if (enabled == true)
                TextButton(
                  onPressed: _openSettings,
                  child: Text(l10n.settingsNotificationsOpenSettings),
                ),
            ],
          ),
          if (enabled == false) ...[
            const Gap(4),
            Text(
              l10n.settingsNotificationsHint,
              style: theme.textTheme.bodySmall?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
          ],
          if (enabled == true) ...[
            if (_exactAlarms == false) ...[
              const Gap(8),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n.settingsNotificationsExactAlarmsOff,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: _busy ? null : _allowExactAlarms,
                    child: Text(l10n.settingsNotificationsExactAlarmsAllow),
                  ),
                ],
              ),
            ],
            if (_ignoringBattery == false) ...[
              const Gap(4),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n.settingsNotificationsBackgroundOff,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: _busy ? null : _allowBackground,
                    child: Text(l10n.settingsNotificationsBackgroundAllow),
                  ),
                ],
              ),
            ],
            const Gap(4),
            TextButton.icon(
              onPressed: _busy ? null : _test,
              icon: const Icon(Icons.notifications_active_outlined, size: 18),
              label: Text(l10n.settingsNotificationsTest),
            ),
          ],
        ],
      ),
    );
  }
}
