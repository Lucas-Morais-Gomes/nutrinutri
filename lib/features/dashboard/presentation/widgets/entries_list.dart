import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:nutrinutri/core/providers.dart';
import 'package:nutrinutri/core/utils/icon_utils.dart';
import 'package:nutrinutri/core/widgets/confirm_dialog.dart';
import 'package:nutrinutri/features/dashboard/presentation/dashboard_providers.dart';
import 'package:nutrinutri/features/diary/application/diary_controller.dart';
import 'package:nutrinutri/features/diary/domain/diary_entry.dart';
import 'package:nutrinutri/l10n/generated/app_localizations.dart';

class EntriesList extends ConsumerWidget {
  const EntriesList({super.key, required this.today, required this.onRefresh});
  final DateTime today;
  final VoidCallback onRefresh;

  bool _isErrorStatus(FoodEntryStatus status) {
    return status == FoodEntryStatus.failed ||
        status == FoodEntryStatus.cancelled;
  }

  String _subtitleFor(
    AppLocalizations l10n,
    String locale,
    DiaryEntry entry,
    String caloriesText,
  ) {
    return switch (entry.status) {
      FoodEntryStatus.processing => l10n.dashboardAnalyzing,
      FoodEntryStatus.failed => l10n.dashboardAiFailed,
      FoodEntryStatus.cancelled => l10n.dashboardAnalysisCancelled,
      FoodEntryStatus.synced => l10n.dashboardEntrySubtitle(
        DateFormat('HH:mm', locale).format(entry.timestamp),
        caloriesText,
      ),
    };
  }

  /// Names created internally by the app (placeholders, water logs) are stored
  /// in English; show their localized version without touching the stored data.
  String _titleFor(AppLocalizations l10n, DiaryEntry entry) {
    switch (entry.name) {
      case 'Analyzing...':
        return l10n.dashboardAnalyzing;
      case 'Analysis Failed':
        return l10n.dashboardAnalysisFailed;
      case 'Analysis Cancelled':
        return l10n.dashboardAnalysisCancelled;
      case 'Unknown Food':
        return l10n.dashboardUnknownFood;
      case 'Unknown Exercise':
        return l10n.dashboardUnknownExercise;
    }
    if (entry.name.startsWith('Water (')) {
      return l10n.dashboardWaterEntry(
        entry.name.substring('Water ('.length).replaceFirst(')', ''),
      );
    }
    return entry.name;
  }

  void _refreshDay(WidgetRef ref) {
    ref.invalidate(dayEntriesProvider(today));
    ref.invalidate(dailySummaryProvider(today));
    onRefresh();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final entriesAsync = ref.watch(dayEntriesProvider(today));
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();

    return entriesAsync.when(
      data: (entries) {
        if (entries.isEmpty) return Text(l10n.dashboardNoEntries);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.dashboardLogs,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const Gap(8),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: entries.length,
              itemBuilder: (context, index) {
                final entry = entries[index];
                final iconData = IconUtils.getIcon(entry.icon);
                final caloriesText =
                    entry.calories == entry.calories.roundToDouble()
                    ? entry.calories.round().toString()
                    : entry.calories.toStringAsFixed(1);
                final isProcessing = entry.status == FoodEntryStatus.processing;
                final isError = _isErrorStatus(entry.status);

                return ListTile(
                  onTap: () async {
                    if (isProcessing) return;

                    await context.push('/add-entry', extra: entry);
                    _refreshDay(ref);
                  },
                  leading: CircleAvatar(
                    backgroundColor: isError
                        ? Theme.of(context).colorScheme.errorContainer
                        : null,
                    child: isProcessing
                        ? const Padding(
                            padding: EdgeInsets.all(8.0),
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : isError
                        ? Icon(
                            Icons.priority_high,
                            color: Theme.of(context).colorScheme.error,
                          )
                        : Icon(iconData),
                  ),
                  title: Text(
                    _titleFor(l10n, entry),
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: isError
                          ? Theme.of(context).colorScheme.error
                          : null,
                    ),
                  ),
                  subtitle: Text(
                    _subtitleFor(l10n, locale, entry, caloriesText),
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (isProcessing)
                        IconButton(
                          icon: const Icon(Icons.close),
                          onPressed: () {
                            ref
                                .read(diaryControllerProvider.notifier)
                                .cancelAnalysis(entry);
                          },
                        ),
                      if (isError) ...[
                        IconButton(
                          icon: const Icon(Icons.refresh),
                          onPressed: () {
                            ref
                                .read(diaryControllerProvider.notifier)
                                .retryAnalysis(entry);
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () async {
                            final confirmed = await showDialog<bool>(
                              context: context,
                              builder: (context) => ConfirmDialog(
                                title: l10n.dashboardDeleteEntryTitle,
                                content: l10n.dashboardDeleteEntryContent,
                                confirmText: l10n.delete,
                                cancelText: l10n.cancel,
                              ),
                            );

                            if (confirmed == true) {
                              await ref
                                  .read(diaryServiceProvider)
                                  .deleteEntry(entry);
                              if (context.mounted) _refreshDay(ref);
                            }
                          },
                        ),
                      ],
                    ],
                  ),
                );
              },
            ),
          ],
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, stack) =>
          Text(l10n.dashboardErrorLoadingEntries(err.toString())),
    );
  }
}
