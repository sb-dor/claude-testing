import 'package:control/control.dart';
import 'package:flutter/material.dart';

import '../../../common/localization/generated/l10n.dart';
import '../../../common/widget/empty_state_widget.dart';
import '../../../common/widget/error_state_widget.dart';
import '../../../common/widget/loading_widget.dart';
import '../controller/notes_controller.dart';
import '../models/note.dart';
import 'notes_config_widget.dart';
import 'notes_note_card.dart';

/// Renders the notes list for the current [NotesState]. Shared by the mobile
/// and desktop screens. [header] is rendered above the list (the activity
/// heatmap is injected here), and stays visible even when the list is empty.
class NotesListView extends StatelessWidget {
  const NotesListView({
    required this.onOpenNote,
    required this.onDeleteNote,
    this.header,
    super.key,
  });

  /// Activity heatmap (or any banner) shown above the notes.
  final Widget? header;

  /// Invoked when a card is tapped (navigates to the note view).
  final void Function(Note note) onOpenNote;

  /// Invoked from a card's delete action (opens the deletion dialog).
  final void Function(Note note) onDeleteNote;

  @override
  Widget build(BuildContext context) {
    final scope = NotesScope.of(context);
    final l10n = Localization.of(context);
    // Rebuilds on every controller state change; each variant maps to a body.
    return StateConsumer<NotesController, NotesState>(
      controller: scope.notesController,
      builder: (context, state, _) => switch (state) {
        Notes$IdleState() ||
        Notes$InProgressState() => _withHeader(const LoadingWidget()),
        Notes$ErrorState(:final error) => _withHeader(
          ErrorStateWidget(
            error: error,
            onRetry: () => scope.notesController.watch(
              sortOrder: scope.sortOrderOrDefault,
            ),
          ),
        ),
        Notes$CompletedState(:final notes) => _buildList(context, notes, l10n),
      },
    );
  }

  // Keeps the [header] on screen above a non-list body (loading/error/empty).
  // The fixed height bounds the otherwise-unconstrained body inside the
  // scrolling [ListView].
  Widget _withHeader(Widget body) {
    if (header == null) return body;
    return ListView(
      children: [
        header!,
        SizedBox(height: 320, child: body),
      ],
    );
  }

  Widget _buildList(BuildContext context, List<Note> notes, Localization l10n) {
    if (notes.isEmpty) {
      return _withHeader(
        EmptyStateWidget(
          title: l10n.notesEmptyTitle,
          hint: l10n.notesEmptyHint,
        ),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      // Reserve one extra slot for the header when present.
      itemCount: notes.length + (header == null ? 0 : 1),
      itemBuilder: (context, index) {
        // Header occupies index 0; note indices are then shifted down by one.
        if (header != null && index == 0) return header!;
        final note = notes[index - (header == null ? 0 : 1)];
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          child: NotesNoteCard(
            note: note,
            onTap: () => onOpenNote(note),
            onDelete: () => onDeleteNote(note),
          ),
        );
      },
    );
  }
}
