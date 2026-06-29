import 'package:control/control.dart';
import 'package:flutter/material.dart';

import '../../../common/localization/generated/l10n.dart';
import '../../../common/widget/adaptive_dialog_widget.dart';
import '../controller/note_deletion_controller.dart';
import 'note_deletion_config_widget.dart';

/// Confirmation dialog: deletes the scoped note and pops on completion.
class NoteDeletionDialogWidget extends StatefulWidget {
  const NoteDeletionDialogWidget({super.key});

  @override
  State<NoteDeletionDialogWidget> createState() =>
      _NoteDeletionDialogWidgetState();
}

class _NoteDeletionDialogWidgetState extends State<NoteDeletionDialogWidget> {
  @override
  Widget build(BuildContext context) {
    // Pull the controller, note id and success callback from the config widget
    // above us — the dialog is intentionally stateless beyond what the scope
    // hands it.
    final scope = NoteDeletionScope.of(context);
    final l10n = Localization.of(context);
    return StateConsumer<NoteDeletionController, NoteDeletionState>(
      controller: scope.noteDeletionController,
      // Side effects on state change: when the delete reports `completed`,
      // notify the opener (e.g. so a detail screen can pop too) and dismiss this
      // dialog. Error/inProgress are handled purely in the builder below.
      listener: (context, controller, oldState, newState) {
        if (newState is NoteDeletion$CompletedState) {
          scope.onSuccessfullyDelete?.call();
          Navigator.of(context).pop();
        }
      },
      // `inProgress` locks the dialog and swaps the confirm button for a spinner
      // (see AdaptiveDialogWidget) — the visible half of the dropped-double-tap
      // guard enforced in the controller.
      builder: (context, state, child) => AdaptiveDialogWidget(
        title: l10n.noteDeletionTitle,
        content: l10n.noteDeletionConfirm,
        inProgress: state is NoteDeletion$InProgressState,
        // Confirm kicks off the delete; the success snackbar copy is passed down
        // and only shown via onMessage after the row is actually removed.
        onConfirm: (ctx) => scope.noteDeletionController.delete(
          scope.noteId,
          deletedMessage: Localization.of(ctx).noteDeletedMessage,
          onMessage: (m) => ScaffoldMessenger.of(
            ctx,
          ).showSnackBar(SnackBar(content: Text(m))),
        ),
      ),
    );
  }
}
