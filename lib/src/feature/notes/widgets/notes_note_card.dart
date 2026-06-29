import 'package:flutter/material.dart';

import '../../../common/localization/generated/l10n.dart';
import '../models/note.dart';

/// Presentational card for a single note. Receives data + callbacks only;
/// it never reaches into controllers or repositories.
class NotesNoteCard extends StatelessWidget {
  const NotesNoteCard({
    required this.note,
    required this.onTap,
    required this.onDelete,
    super.key,
  });

  /// Note to render.
  final Note note;

  /// Tapping the tile opens the note.
  final VoidCallback onTap;

  /// Pressing the trailing icon requests deletion.
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = Localization.of(context);
    // Fall back to a localized "Untitled" label for a blank/whitespace title.
    final title = note.title.trim().isEmpty ? l10n.noteUntitled : note.title;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        onTap: onTap,
        // Pinned notes get an accented pin icon; others a neutral notes glyph.
        leading: note.pinned
            ? Icon(Icons.push_pin, size: 20, color: theme.colorScheme.primary)
            : const Icon(Icons.notes, size: 20),
        title: Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
        // Hide the subtitle entirely when there is no body text.
        subtitle: note.content.trim().isEmpty
            ? null
            : Text(note.content, maxLines: 2, overflow: TextOverflow.ellipsis),
        trailing: IconButton(
          tooltip: l10n.actionDelete,
          icon: const Icon(Icons.delete_outline),
          onPressed: onDelete,
        ),
      ),
    );
  }
}
