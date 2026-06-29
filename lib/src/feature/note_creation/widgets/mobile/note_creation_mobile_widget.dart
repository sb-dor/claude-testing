import 'package:control/control.dart';
import 'package:flutter/material.dart';

import '../../../../common/localization/generated/l10n.dart';
import '../../controller/note_creation_controller.dart';
import '../note_creation_config_widget.dart';
import '../note_creation_form.dart';

/// Mobile create/edit screen: app bar with a Save action and the shared form.
///
/// Reacts to the async save state — disables Save (showing a spinner) while a
/// write is in flight, pops on success and surfaces failures as a snackbar.
class NoteCreationMobileWidget extends StatelessWidget {
  const NoteCreationMobileWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final scope = NoteCreationScope.of(context);
    final l10n = Localization.of(context);
    // `listener` reacts to save outcomes (one-shot side effects); `builder`
    // reflects the current state in the UI (spinner vs Save button).
    return StateConsumer<NoteCreationController, NoteCreationState>(
      controller: scope.noteCreationController,
      listener: (context, controller, oldState, newState) {
        switch (newState) {
          // Save succeeded: leave the screen — the success snackbar is shown by
          // the data controller's onMessage callback, see [_save].
          case NoteCreation$CompletedState():
            Navigator.of(context).pop();
          // Save failed: stay on the screen and surface a generic error.
          case NoteCreation$ErrorState():
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(l10n.errorGeneric)));
          // Nothing to do for the resting/working states.
          case NoteCreation$IdleState() || NoteCreation$InProgressState():
            break;
        }
      },
      builder: (context, state, child) {
        final inProgress = state is NoteCreation$InProgressState;
        // Block back-navigation while a write is in flight so the user can't
        // dismiss the screen mid-save.
        return PopScope(
          canPop: !inProgress,
          child: Scaffold(
            appBar: AppBar(
              title: Text(
                scope.isEditing ? l10n.noteEditTitle : l10n.noteCreateTitle,
              ),
              // Edit vs create only changes the title copy; the form is identical.
              actions: [
                // Swap the Save button for a spinner while the write runs.
                if (inProgress)
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Center(
                      child: SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator.adaptive(
                          strokeWidth: 2,
                        ),
                      ),
                    ),
                  )
                else
                  TextButton(
                    onPressed: () => _save(context),
                    child: Text(l10n.actionSave),
                  ),
              ],
            ),
            body: const NoteCreationForm(),
          ),
        );
      },
    );
  }

  // Triggers the save. Resolves the localized "Note saved" string here (the
  // controller has no BuildContext) and shows it as a snackbar on success. The
  // messenger is captured before the await so it survives the navigator pop.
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
