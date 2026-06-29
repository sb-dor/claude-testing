import 'package:drift/drift.dart';

import '../../../common/database/database.dart';
import '../models/note.dart';

/// Maps between the Drift row type ([NoteTableData]) and the domain [Note].
/// Shared by every `note_*` repository so DB-shape knowledge stays in one place.
extension NoteRowMapper on NoteTableData {
  /// Converts a persisted DB row into the immutable domain [Note].
  Note toModel() => Note(
    id: id,
    title: title,
    content: content,
    pinned: pinned,
    createdAt: createdAt,
    updatedAt: updatedAt,
  );
}

/// Builds an insert/update companion from a domain [Note].
extension NoteCompanionMapper on Note {
  /// Companion for an INSERT. The [Note.id] is intentionally omitted so the
  /// table's auto-increment assigns it.
  NoteTableCompanion toInsertCompanion() => NoteTableCompanion.insert(
    title: Value(title),
    content: Value(content),
    pinned: Value(pinned),
    createdAt: createdAt,
    updatedAt: updatedAt,
  );

  /// Companion for an UPDATE keyed by [Note.id]. [Note.createdAt] is deliberately
  /// left out so editing a note never rewrites its original creation timestamp.
  NoteTableCompanion toUpdateCompanion() => NoteTableCompanion(
    id: Value(id),
    title: Value(title),
    content: Value(content),
    pinned: Value(pinned),
    updatedAt: Value(updatedAt),
  );
}
