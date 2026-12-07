import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:nutrinutri/core/widgets/confirm_dialog.dart';
import 'package:nutrinutri/l10n/generated/app_localizations.dart';

class EntryActionButtons extends StatelessWidget {
  const EntryActionButtons({
    super.key,
    required this.isEditing,
    required this.onSave,
    this.onDeleteConfirmed,
    this.isLoading = false,
  });
  final bool isEditing;
  final VoidCallback onSave;
  final Future<void> Function()? onDeleteConfirmed;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Row(
      children: [
        if (isEditing) ...[
          Expanded(
            child: OutlinedButton.icon(
              onPressed: isLoading
                  ? null
                  : () async {
                      final confirmed = await showDialog<bool>(
                        context: context,
                        builder: (context) => ConfirmDialog(
                          title: l10n.loggingDeleteEntry,
                          content: l10n.loggingDeleteEntryConfirm,
                          confirmText: l10n.delete,
                          cancelText: l10n.cancel,
                        ),
                      );

                      if (confirmed == true && onDeleteConfirmed != null) {
                        await onDeleteConfirmed!();
                      }
                    },
              icon: const Icon(Icons.delete_outline),
              label: Text(l10n.delete),
              style: OutlinedButton.styleFrom(
                foregroundColor: Theme.of(context).colorScheme.error,
                side: BorderSide(color: Theme.of(context).colorScheme.error),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          const Gap(16),
        ],
        Expanded(
          child: FilledButton.icon(
            onPressed: isLoading ? null : onSave,
            icon: const Icon(Icons.check_circle_outline),
            label: Text(
              isEditing ? l10n.loggingUpdateEntry : l10n.loggingSaveToDiary,
            ),
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
