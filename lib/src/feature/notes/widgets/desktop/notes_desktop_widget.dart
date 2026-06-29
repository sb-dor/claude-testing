import 'package:flutter/material.dart';

import '../../../../common/localization/generated/l10n.dart';
import '../../../activity/widgets/activity_config_widget.dart';
import '../../../note_by_id/widgets/note_by_id_config_widget.dart';
import '../../../note_creation/widgets/note_creation_config_widget.dart';
import '../../../note_deletion/widgets/note_deletion_config_widget.dart';
import '../../../settings/widgets/settings_config_widget.dart';
import '../../models/note.dart';
import '../notes_list_view.dart';
import '../notes_sort_menu.dart';

/// Desktop notes screen: same data, centered and width-constrained, with the
/// create action promoted to a labelled button in the app bar.
class NotesDesktopWidget extends StatelessWidget {
  const NotesDesktopWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = Localization.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.notesTitle),
        actions: [
          const NotesSortMenu(),
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            tooltip: l10n.settingsTitle,
            onPressed: () => SettingsConfigWidget.open(context),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: FilledButton.icon(
              onPressed: () => NoteCreationConfigWidget.open(context),
              icon: const Icon(Icons.add),
              label: Text(l10n.noteCreateTitle),
            ),
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 820),
          child: NotesListView(
            header: const ActivityConfigWidget(),
            onOpenNote: (note) => _openNote(context, note),
            onDeleteNote: (note) => _deleteNote(context, note),
          ),
        ),
      ),
    );
  }

  // Pushes the read-only note view for the tapped note.
  void _openNote(BuildContext context, Note note) =>
      NoteByIdConfigWidget.open(context, noteId: note.id);

  // Shows the deletion confirmation dialog for the note.
  void _deleteNote(BuildContext context, Note note) =>
      NoteDeletionConfigWidget.show(context, noteId: note.id);
}
