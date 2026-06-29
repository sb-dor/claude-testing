import 'package:flutter/material.dart';

import '../localization/generated/l10n.dart';

/// Reusable error state with a retry affordance, shown for controller error
/// states. Pass [onRetry] to re-trigger the failed controller action.
class ErrorStateWidget extends StatelessWidget {
  const ErrorStateWidget({this.error, this.onRetry, super.key});

  final Object? error;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = Localization.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.error_outline, size: 64, color: theme.colorScheme.error),
            const SizedBox(height: 16),
            Text(
              l10n.errorGeneric,
              style: theme.textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            if (onRetry != null) ...[
              const SizedBox(height: 16),
              FilledButton.tonal(
                onPressed: onRetry,
                child: Text(l10n.actionRetry),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
