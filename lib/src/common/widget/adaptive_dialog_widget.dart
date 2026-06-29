import 'package:flutter/material.dart';

import '../localization/generated/l10n.dart';

/// Confirmation dialog used by destructive flows (e.g. note deletion).
///
/// While [inProgress] is true the dialog cannot be dismissed (`PopScope`) and
/// the confirm button shows a spinner, preventing duplicate submissions.
class AdaptiveDialogWidget extends StatelessWidget {
  const AdaptiveDialogWidget({
    required this.title,
    required this.content,
    required this.onConfirm,
    this.inProgress = false,
    this.confirmLabel,
    this.cancelLabel,
    this.isDestructive = true,
    super.key,
  });

  final String title;
  final String content;
  final void Function(BuildContext context) onConfirm;
  final bool inProgress;
  final String? confirmLabel;
  final String? cancelLabel;
  final bool isDestructive;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = Localization.of(context);
    return PopScope(
      canPop: !inProgress,
      child: AlertDialog(
        title: Text(title),
        content: Text(content),
        actions: [
          TextButton(
            onPressed: inProgress ? null : () => Navigator.of(context).pop(),
            child: Text(cancelLabel ?? l10n.actionCancel),
          ),
          FilledButton(
            style: isDestructive
                ? FilledButton.styleFrom(
                    backgroundColor: theme.colorScheme.error,
                  )
                : null,
            onPressed: inProgress ? null : () => onConfirm(context),
            child: inProgress
                ? const SizedBox(
                    height: 18,
                    width: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(confirmLabel ?? l10n.actionDelete),
          ),
        ],
      ),
    );
  }
}
