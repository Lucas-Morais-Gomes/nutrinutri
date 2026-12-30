import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:nutrinutri/core/providers.dart';
import 'package:nutrinutri/features/dashboard/presentation/dashboard_providers.dart';
import 'package:nutrinutri/features/health/application/health_providers.dart';
import 'package:nutrinutri/features/health/application/health_sync_service.dart';
import 'package:nutrinutri/features/health/data/health_data_source.dart';
import 'package:nutrinutri/features/health/domain/daily_health_data.dart';
import 'package:nutrinutri/l10n/generated/app_localizations.dart';

/// Card on the dashboard with the watch data for the selected day.
class HealthSummaryCard extends ConsumerWidget {
  const HealthSummaryCard({super.key, required this.date});

  final DateTime date;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final overviewAsync = ref.watch(healthOverviewProvider);
    final uiState = ref.watch(healthSyncControllerProvider);
    final busy = uiState.busy;

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.watch, color: Theme.of(context).colorScheme.primary),
                const Gap(8),
                Expanded(
                  child: Text(
                    l10n.healthCardTitle,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                if (busy)
                  const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
              ],
            ),
            const Gap(12),
            overviewAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) =>
                  Text(l10n.errorWithMessage(error.toString())),
              data: (overview) => _buildBody(
                context,
                ref,
                overview,
                busy,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    WidgetRef ref,
    HealthOverview overview,
    bool busy,
  ) {
    final l10n = AppLocalizations.of(context);
    switch (overview.availability) {
      case HealthAvailability.unavailable:
        return Text(l10n.healthUnavailable);
      case HealthAvailability.updateRequired:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.healthUpdateRequired),
            const Gap(12),
            FilledButton.icon(
              onPressed: () =>
                  ref.read(healthSyncControllerProvider.notifier).installOrUpdate(),
              icon: const Icon(Icons.system_update),
              label: Text(l10n.healthInstallUpdate),
            ),
          ],
        );
      case HealthAvailability.available:
        break;
    }

    if (!overview.enabled) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.healthDisabledBody),
          const Gap(12),
          FilledButton.icon(
            onPressed: busy ? null : () => _enable(context, ref),
            icon: const Icon(Icons.link),
            label: Text(l10n.healthConnectButton),
          ),
        ],
      );
    }

    if (!overview.hasAnyPermission) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.healthNoPermission),
          if (overview.lastError != null) ...[
            const Gap(12),
            _ErrorBanner(
              message: l10n.healthSyncFailed(overview.lastError!),
              onRetry: busy ? null : () => _sync(context, ref),
            ),
          ],
          const Gap(12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              FilledButton.icon(
                onPressed: busy ? null : () => _sync(context, ref),
                icon: const Icon(Icons.key),
                label: Text(l10n.healthGrantAccess),
              ),
              OutlinedButton.icon(
                onPressed: () => ref
                    .read(healthSyncControllerProvider.notifier)
                    .openHealthConnect(),
                icon: const Icon(Icons.open_in_new),
                label: Text(l10n.healthOpenHealthConnect),
              ),
            ],
          ),
        ],
      );
    }

    final dayAsync = ref.watch(healthDayProvider(date));
    final summary = ref.watch(dailySummaryProvider(date)).value;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (!overview.hasAllPermissions) ...[
          _PartialPermissionsNotice(
            granted: overview.granted.length,
            total: HealthMetric.values.length,
            onComplete: busy ? null : () => _completePermissions(context, ref),
          ),
          const Gap(12),
        ],
        if (overview.lastError != null) ...[
          _ErrorBanner(
            message: l10n.healthSyncFailed(overview.lastError!),
            onRetry: busy ? null : () => _sync(context, ref),
          ),
          const Gap(12),
        ],
        dayAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, _) => Text(l10n.errorWithMessage(error.toString())),
          data: (data) {
            if (data == null || !data.hasAnyData) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.healthNoDataForDay),
                  const Gap(12),
                  _SyncButton(busy: busy, onSync: () => _sync(context, ref)),
                ],
              );
            }
            return _DayData(
              data: data,
              manualBurned: summary?['manualCaloriesBurned'] ?? 0,
              lastSyncAtMs: overview.lastSyncAtMs,
              busy: busy,
              onSync: () => _sync(context, ref),
            );
          },
        ),
      ],
    );
  }

  Future<void> _enable(BuildContext context, WidgetRef ref) async {
    final outcome = await ref
        .read(healthSyncControllerProvider.notifier)
        .enable();
    if (!context.mounted) return;
    await _showOutcome(context, ref, outcome);
  }

  Future<void> _sync(BuildContext context, WidgetRef ref) async {
    final outcome = await ref
        .read(healthSyncControllerProvider.notifier)
        .syncNow();
    if (!context.mounted) return;
    await _showOutcome(context, ref, outcome);
  }

  Future<void> _completePermissions(
    BuildContext context,
    WidgetRef ref,
  ) async {
    final outcome = await ref
        .read(healthSyncControllerProvider.notifier)
        .completePermissions();
    if (!context.mounted) return;
    await _showOutcome(context, ref, outcome);
  }

  Future<void> _showOutcome(
    BuildContext context,
    WidgetRef ref,
    HealthSyncOutcome outcome,
  ) async {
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
        if (!context.mounted) return;
        message = l10n.healthSyncFailed(error ?? '');
    }
    if (!context.mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }
}

class _DayData extends StatelessWidget {
  const _DayData({
    required this.data,
    required this.manualBurned,
    required this.lastSyncAtMs,
    required this.busy,
    required this.onSync,
  });

  final DailyHealthData data;
  final double manualBurned;
  final int? lastSyncAtMs;
  final bool busy;
  final VoidCallback onSync;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final normalized = data.normalized();
    final numberFormat = NumberFormat.decimalPattern(l10n.localeName);
    final active = normalized.effectiveActiveCalories;
    final energy = <({String label, double value})>[
      if (active != null)
        (label: l10n.healthActiveCalories, value: active),
      if (normalized.basalCalories != null)
        (label: l10n.healthBasalCalories, value: normalized.basalCalories!),
      if (normalized.totalCalories != null)
        (label: l10n.healthTotalCalories, value: normalized.totalCalories!),
    ];
    final showManualNote = active != null && manualBurned > active;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (energy.isNotEmpty)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (var i = 0; i < energy.length; i++) ...[
                if (i > 0) const Gap(12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        energy[i].label,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      const Gap(2),
                      Text(
                        '${numberFormat.format(energy[i].value.round())} kcal',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        if (energy.isNotEmpty) const Gap(16),
        LayoutBuilder(
          builder: (context, constraints) {
            const spacing = 12.0;
            final width = ((constraints.maxWidth - spacing) / 2)
                .floorToDouble();
            final items = <Widget>[
              if (normalized.steps != null)
                _MetricTile(
                  width: width,
                  icon: Icons.directions_walk,
                  label: l10n.healthSteps,
                  value: numberFormat.format(normalized.steps),
                ),
              if (normalized.avgHeartRate != null)
                _MetricTile(
                  width: width,
                  icon: Icons.favorite,
                  label: l10n.healthAvgHeartRate,
                  value: '${_formatBpm(normalized.avgHeartRate!)} bpm',
                ),
              if (normalized.restingHeartRate != null)
                _MetricTile(
                  width: width,
                  icon: Icons.favorite_border,
                  label: l10n.healthRestingHeartRate,
                  value: '${_formatBpm(normalized.restingHeartRate!)} bpm',
                ),
              if (normalized.sleepMinutes != null)
                _MetricTile(
                  width: width,
                  icon: Icons.bedtime,
                  label: l10n.healthSleep,
                  value: l10n.healthSleepDuration(
                    '${normalized.sleepMinutes! ~/ 60}',
                    '${normalized.sleepMinutes! % 60}',
                  ),
                ),
            ];
            return Wrap(
              spacing: spacing,
              runSpacing: 12,
              children: items,
            );
          },
        ),
        if (showManualNote) ...[
          const Gap(12),
          Text(
            l10n.healthBudgetFromWorkout('${manualBurned.round()}'),
            style: const TextStyle(
              fontSize: 12,
              color: Colors.orange,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
        const Gap(12),
        Row(
          children: [
            if (lastSyncAtMs != null)
              Expanded(
                child: Text(
                  l10n.healthUpdatedAt(_formatSyncTime(context, lastSyncAtMs!)),
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              )
            else
              const Spacer(),
            _SyncButton(busy: busy, onSync: onSync),
          ],
        ),
      ],
    );
  }

  static String _formatBpm(double value) {
    return value == value.roundToDouble()
        ? value.round().toString()
        : value.toStringAsFixed(1);
  }

  static String _formatSyncTime(BuildContext context, int millis) {
    final l10n = AppLocalizations.of(context);
    final date = DateTime.fromMillisecondsSinceEpoch(millis);
    return DateFormat.yMd(l10n.localeName).add_Hm().format(date);
  }
}

class _MetricTile extends StatelessWidget {
  const _MetricTile({
    required this.width,
    required this.icon,
    required this.label,
    required this.value,
  });

  final double width;
  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: Row(
        children: [
          Icon(icon, size: 20, color: Theme.of(context).colorScheme.primary),
          const Gap(8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: Theme.of(context).textTheme.bodySmall),
                Text(
                  value,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SyncButton extends StatelessWidget {
  const _SyncButton({required this.busy, required this.onSync});

  final bool busy;
  final VoidCallback onSync;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return TextButton.icon(
      onPressed: busy ? null : onSync,
      icon: const Icon(Icons.sync, size: 18),
      label: Text(busy ? l10n.healthSyncing : l10n.healthSyncNow),
    );
  }
}

class _ErrorBanner extends StatelessWidget {
  const _ErrorBanner({required this.message, required this.onRetry});

  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final color = Theme.of(context).colorScheme.error;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(Icons.error_outline, size: 18, color: color),
          const Gap(8),
          Expanded(
            child: Text(
              message,
              style: TextStyle(color: color, fontSize: 12),
            ),
          ),
          TextButton(
            onPressed: onRetry,
            child: Text(l10n.healthRetry),
          ),
        ],
      ),
    );
  }
}

class _PartialPermissionsNotice extends StatelessWidget {
  const _PartialPermissionsNotice({
    required this.granted,
    required this.total,
    required this.onComplete,
  });

  final int granted;
  final int total;
  final VoidCallback? onComplete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: Theme.of(
          context,
        ).colorScheme.primary.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(
            Icons.info_outline,
            size: 18,
            color: Theme.of(context).colorScheme.primary,
          ),
          const Gap(8),
          Expanded(
            child: Text(
              l10n.healthPartialPermissions('$granted', '$total'),
              style: const TextStyle(fontSize: 12),
            ),
          ),
          TextButton(
            onPressed: onComplete,
            child: Text(l10n.healthCompletePermissions),
          ),
        ],
      ),
    );
  }
}
