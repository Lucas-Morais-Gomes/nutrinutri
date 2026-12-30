import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:nutrinutri/core/providers.dart';
import 'package:nutrinutri/features/health/application/health_providers.dart';
import 'package:nutrinutri/features/health/application/health_sync_service.dart';
import 'package:nutrinutri/features/health/data/health_data_source.dart';
import 'package:nutrinutri/features/health/domain/daily_health_data.dart';
import 'package:nutrinutri/l10n/generated/app_localizations.dart';

/// Settings tile for Health Connect: enable/disable, permissions, sync.
class HealthSettingsTile extends ConsumerStatefulWidget {
  const HealthSettingsTile({super.key});

  @override
  ConsumerState<HealthSettingsTile> createState() => _HealthSettingsTileState();
}

class _HealthSettingsTileState extends ConsumerState<HealthSettingsTile>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // The user may grant permissions in Health Connect and come back.
    if (state == AppLifecycleState.resumed) {
      ref.read(healthRevisionProvider.notifier).bump();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final overviewAsync = ref.watch(healthOverviewProvider);
    final busy = ref.watch(healthSyncControllerProvider).busy;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            l10n.healthSectionTitle,
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
        const Gap(8),
        overviewAsync.when(
          loading: () => const Padding(
            padding: EdgeInsets.all(16),
            child: Center(child: CircularProgressIndicator()),
          ),
          error: (error, _) => Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(l10n.errorWithMessage(error.toString())),
          ),
          data: (overview) => _buildContent(context, overview, busy),
        ),
      ],
    );
  }

  Widget _buildContent(
    BuildContext context,
    HealthOverview overview,
    bool busy,
  ) {
    final l10n = AppLocalizations.of(context);
    switch (overview.availability) {
      case HealthAvailability.unavailable:
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.healthConnectTitle),
              const Gap(4),
              Text(
                l10n.healthUnavailable,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        );
      case HealthAvailability.updateRequired:
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.healthConnectTitle),
              const Gap(4),
              Text(
                l10n.healthUpdateRequired,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const Gap(8),
              FilledButton.icon(
                onPressed: () => ref
                    .read(healthSyncControllerProvider.notifier)
                    .installOrUpdate(),
                icon: const Icon(Icons.system_update),
                label: Text(l10n.healthInstallUpdate),
              ),
            ],
          ),
        );
      case HealthAvailability.available:
        break;
    }

    final status = _statusText(l10n, overview);
    final partial =
        overview.enabled &&
        overview.hasAnyPermission &&
        !overview.hasAllPermissions;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SwitchListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 16),
          title: Text(l10n.healthConnectTitle),
          subtitle: Text(status),
          value: overview.enabled,
          onChanged: busy
              ? null
              : (value) {
                  if (value) {
                    unawaited(_enable());
                  } else {
                    unawaited(
                      ref
                          .read(healthSyncControllerProvider.notifier)
                          .disable(),
                    );
                  }
                },
        ),
        if (overview.enabled) ...[
          if (partial)
            ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16),
              leading: const Icon(Icons.key),
              title: Text(l10n.healthCompletePermissions),
              subtitle: Text(
                l10n.healthPartialPermissions(
                  '${overview.granted.length}',
                  '${HealthMetric.values.length}',
                ),
              ),
              onTap: busy ? null : () => unawaited(_completePermissions()),
            ),
          ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16),
            leading: const Icon(Icons.sync),
            title: Text(l10n.healthSyncNow),
            subtitle: busy ? Text(l10n.healthSyncing) : null,
            onTap: busy ? null : () => unawaited(_sync()),
          ),
          ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16),
            leading: const Icon(Icons.open_in_new),
            title: Text(l10n.healthOpenHealthConnect),
            onTap: () => ref
                .read(healthSyncControllerProvider.notifier)
                .openHealthConnect(),
          ),
          if (overview.lastSyncAtMs != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
              child: Text(
                l10n.healthLastSync(
                  _formatSyncTime(l10n, overview.lastSyncAtMs!),
                ),
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          if (overview.lastError != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
              child: Text(
                l10n.healthSyncFailed(overview.lastError!),
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.error,
                ),
              ),
            ),
          const Gap(8),
        ],
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            l10n.healthPriorityHint,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ),
      ],
    );
  }

  String _statusText(AppLocalizations l10n, HealthOverview overview) {
    if (!overview.enabled) return l10n.healthDisabledBody;
    if (!overview.hasAnyPermission) return l10n.healthNoPermission;
    if (!overview.hasAllPermissions) {
      return l10n.healthPartialPermissions(
        '${overview.granted.length}',
        '${HealthMetric.values.length}',
      );
    }
    return l10n.healthConnected;
  }

  String _formatSyncTime(AppLocalizations l10n, int millis) {
    final date = DateTime.fromMillisecondsSinceEpoch(millis);
    return DateFormat.yMd(l10n.localeName).add_Hm().format(date);
  }

  Future<void> _enable() async {
    final outcome = await ref
        .read(healthSyncControllerProvider.notifier)
        .enable();
    if (!mounted) return;
    await _showOutcome(outcome);
  }

  Future<void> _sync() async {
    final outcome = await ref
        .read(healthSyncControllerProvider.notifier)
        .syncNow();
    if (!mounted) return;
    await _showOutcome(outcome);
  }

  Future<void> _completePermissions() async {
    final outcome = await ref
        .read(healthSyncControllerProvider.notifier)
        .completePermissions();
    if (!mounted) return;
    await _showOutcome(outcome);
  }

  Future<void> _showOutcome(HealthSyncOutcome outcome) async {
    final l10n = AppLocalizations.of(context);
    String? message;
    switch (outcome) {
      case HealthSyncOutcome.synced:
      case HealthSyncOutcome.skippedDisabled:
        return;
      case HealthSyncOutcome.noPermission:
        message = l10n.healthEnableDenied;
      case HealthSyncOutcome.unavailable:
        message = l10n.healthUnavailable;
      case HealthSyncOutcome.failed:
        final error = await ref
            .read(settingsServiceProvider)
            .getHealthLastSyncError();
        if (!mounted) return;
        message = l10n.healthSyncFailed(error ?? '');
    }
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }
}
