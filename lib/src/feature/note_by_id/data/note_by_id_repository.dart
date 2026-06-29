import '../../../common/database/database.dart';
import '../../notes/data/note_mapper.dart';
import '../../notes/models/note.dart';

/// Read side of the by-id loader: fetches a single [Note] by primary key.
abstract interface class INoteByIdRepository {
  /// Loads the note with [id]. Throws if no matching row exists.
  Future<Note> noteById(int id);
}

/// Drift-backed [INoteByIdRepository]: a single-row primary-key lookup.
final class NoteByIdRepositoryImpl implements INoteByIdRepository {
  NoteByIdRepositoryImpl({required this.database});

  /// Shared app database; the lookup runs against its `noteTable`.
  final AppDatabase database;

  @override
  Future<Note> noteById(int id) async {
    // `getSingle()` throws when the row is absent, surfacing a clean error to
    // the controller's error state. The shared mapper keeps DB-shape knowledge
    // in one place (see note_mapper.dart).
    final row = await (database.select(
      database.noteTable,
    )..where((t) => t.id.equals(id))).getSingle();
    return row.toModel();
  }
}
