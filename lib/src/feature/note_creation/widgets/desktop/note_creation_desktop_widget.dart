import 'package:control/control.dart';
import 'package:flutter/material.dart';

import '../../../../common/localization/generated/l10n.dart';
import '../../controller/note_creation_controller.dart';
import '../note_creation_config_widget.dart';
import '../note_creation_form.dart';

/// Desktop create/edit screen: same form as mobile, centered and
/// width-constrained, with the Save action promoted to a labelled button.
class NoteCreationDesktopWidget extends StatelessWidget {
  const NoteCreationDesktopWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final scope = NoteCreationScope.of(context);
    final l10n = Localization.of(context);
    // Same state-driven behaviour as the mobile screen (see its widget for the
    // listener/builder split); only the layout and Save affordance differ.
    return StateConsumer<NoteCreationController, NoteCreationState>(
      controller: scope.noteCreationController,
      listener: (context, controller, oldState, newState) {
        switch (newState) {
          // Save succeeded: pop back; the snackbar is raised in [_save].
          case NoteCreation$CompletedState():
            Navigator.of(context).pop();
          // Save failed: keep the form open and report a generic error.
          case NoteCreation$ErrorState():
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(l10n.errorGeneric)));
          case NoteCreation$IdleState() || NoteCreation$InProgressState():
            break;
        }
      },
      builder: (context, state, child) {
        final inProgress = state is NoteCreation$InProgressState;
        // Prevent leaving the screen while the write is in flight.
        return PopScope(
          canPop: !inProgress,
          child: Scaffold(
            appBar: AppBar(
              // "Edit note" when pre-filled, "New note" for a fresh draft.
              title: Text(
                scope.isEditing ? l10n.noteEditTitle : l10n.noteCreateTitle,
              ),
              actions: [
                // Desktop promotes Save to a labelled button; it shows an inline
                // spinner and is disabled while the write runs.
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: FilledButton.icon(
                    onPressed: inProgress ? null : () => _save(context),
                    icon: inProgress
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator.adaptive(
                              strokeWidth: 2,
                            ),
                          )
                        : const Icon(Icons.save),
                    label: Text(l10n.actionSave),
                  ),
                ),
              ],
            ),
            body: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 820),
                child: const NoteCreationForm(),
              ),
            ),
          ),
        );
      },
    );
  }

  // Resolves the localized success message here (the controller is
  // context-free) and shows it via the captured messenger on success.
  void _save(BuildContext context) {
    final scope = NoteCreationScope.of(context);
    final messenger = ScaffoldMessenger.of(context);
    scope.save(
      savedMessage: Localization.of(context).noteSavedMessage,
      onMessage: (message) =>
          messenger.showSnackBar(SnackBar(content: Text(message))),
    );
  }
}
