import 'package:flutter/foundation.dart';

/// Immutable domain model for a note. Shared across all `note_*` features.
///
/// A note that has not been persisted yet uses [Note.draft], whose [id] is
/// [unsavedId]; repositories treat that as "insert" rather than "update".
@immutable
class Note {
  const Note({
    required this.id,
    required this.title,
    required this.content,
    required this.pinned,
    required this.createdAt,
    required this.updatedAt,
  });

  /// Sentinel [id] for a note that has never been saved.
  static const int unsavedId = 0;

  /// A blank, unsaved note for the creation form.
  factory Note.draft() {
    final now = DateTime.now();
    return Note(
      id: unsavedId,
      title: '',
      content: '',
      pinned: false,
      createdAt: now,
      updatedAt: now,
    );
  }

  /// Primary key; [unsavedId] until the note has been persisted.
  final int id;
  final String title;
  final String content;

  /// Whether the note is pinned; pinned notes sort ahead of all others.
  final bool pinned;

  /// When the note was first created (drives the activity heatmap).
  final DateTime createdAt;

  /// When the note was last edited (drives `updatedDesc` sorting).
  final DateTime updatedAt;

  /// True once the note exists in the database (has a real [id]).
  bool get isPersisted => id != unsavedId;

  /// Returns a copy with the given fields replaced. A `null` argument keeps the
  /// current value; all fields here are non-nullable, so a plain `??` suffices.
  Note copyWith({
    int? id,
    String? title,
    String? content,
    bool? pinned,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Note(
    id: id ?? this.id,
    title: title ?? this.title,
    content: content ?? this.content,
    pinned: pinned ?? this.pinned,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Note &&
          other.id == id &&
          other.title == title &&
          other.content == content &&
          other.pinned == pinned &&
          other.createdAt == createdAt &&
          other.updatedAt == updatedAt;

  @override
  int get hashCode =>
      Object.hash(id, title, content, pinned, createdAt, updatedAt);
}
