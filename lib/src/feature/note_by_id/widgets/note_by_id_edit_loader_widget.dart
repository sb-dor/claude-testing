import 'package:control/control.dart';
import 'package:flutter/material.dart';

import '../../../common/widget/error_state_widget.dart';
import '../../../common/widget/loading_widget.dart';
import '../../note_creation/widgets/note_creation_config_widget.dart';
import '../controller/note_by_id_controller.dart';
import 'note_by_id_config_widget.dart';

/// Loader dialog body: shows progress while the note loads, then closes itself
/// and opens the edit form; on error offers a retry.
class NoteByIdEditLoaderWidget extends StatefulWidget {
  const NoteByIdEditLoaderWidget({super.key});

  @override
  State<NoteByIdEditLoaderWidget> createState() =>
      _NoteByIdEditLoaderWidgetState();
}

class _NoteByIdEditLoaderWidgetState extends State<NoteByIdEditLoaderWidget> {
  /// Guards against re-handling the completed state (the listener may fire more
  /// than once across rebuilds).
  bool _handled = false;

  @override
  Widget build(BuildContext context) {
    final scope = NoteByIdScope.of(context);
    return StateConsumer<NoteByIdController, NoteByIdState>(
      controller: scope.noteByIdController,
      listener: (context, controller, oldState, newState) {
        if (newState is NoteById$CompletedState && !_handled) {
          _handled = true;
          final note = newState.note;
          // Close this loader dialog, then open the edit form with the note.
          Navigator.of(context).pop();
          NoteCreationConfigWidget.open(context, note: note);
        }
      },
      // Visuals per state. The `completed` case is handled in the listener
      // above (it pops + hands off), so here it transiently keeps showing the
      // spinner until the pop lands — only error gets a distinct body.
      builder: (context, state, child) => switch (state) {
        NoteById$ErrorState(:final error) => AlertDialog(
          content: ErrorStateWidget(
            error: error,
            // Re-runs the same load; the controller serialises it.
            onRetry: () => scope.noteByIdController.load(scope.noteId),
          ),
        ),
        // idle / inProgress / completed: spinner inside a fixed-height dialog.
        _ => const AlertDialog(
          content: SizedBox(height: 80, child: LoadingWidget()),
        ),
      },
    );
  }
}
