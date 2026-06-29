import '../../../common/database/database.dart';

/// Write side of the note deletion domain: removes a single note by id.
abstract interface class INoteDeletionRepository {
  /// Deletes the note with the given [id].
  Future<void> delete(int id);
}

/// Drift-backed implementation: deletes straight from the shared [AppDatabase].
final class NoteDeletionRepositoryImpl implements INoteDeletionRepository {
  NoteDeletionRepositoryImpl({required this.database});

  /// The single app-wide database injected via `Dependencies`.
  final AppDatabase database;

  @override
  // Issues `DELETE FROM note_table WHERE id = ?`. A no-op (deleting a missing
  // id) still completes normally, which is fine for the confirm flow. The
  // existing list view is driven by Drift's reactive `watch()`, so removing the
  // row automatically re-emits the updated list — no manual refresh needed.
  Future<void> delete(int id) =>
      (database.delete(database.noteTable)..where((t) => t.id.equals(id))).go();
}
