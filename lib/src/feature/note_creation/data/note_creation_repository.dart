import '../../../common/database/database.dart';
import '../../notes/data/note_mapper.dart';
import '../../notes/models/note.dart';

/// Write side of the notes domain: persists a single note.
///
/// One interface handles both create and update — the repository decides which
/// based on [Note.isPersisted], so callers never need to branch.
abstract interface class INoteCreationRepository {
  /// Inserts a draft or updates an existing note, returning the saved note
  /// (with a real [Note.id] and refreshed timestamps).
  Future<Note> save(Note note);
}

final class NoteCreationRepositoryImpl implements INoteCreationRepository {
  NoteCreationRepositoryImpl({required this.database});

  final AppDatabase database;

  @override
  Future<Note> save(Note note) async {
    final now = DateTime.now();
    if (note.isPersisted) {
      // Existing row: bump `updatedAt` and replace it in place.
      final updated = note.copyWith(updatedAt: now);
      await database
          .update(database.noteTable)
          .replace(updated.toUpdateCompanion());
      return updated;
    }
    // New draft: stamp both timestamps and capture the generated id.
    final draft = note.copyWith(createdAt: now, updatedAt: now);
    final id = await database
        .into(database.noteTable)
        .insert(draft.toInsertCompanion());
    return draft.copyWith(id: id);
  }
}
