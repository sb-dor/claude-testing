import 'package:drift/drift.dart';

import '../../../common/database/database.dart';
import '../../../common/model/sort_order.dart';
import '../models/note.dart';
import 'note_mapper.dart';

/// Read side of the notes domain: a reactive list of all notes.
abstract interface class INotesRepository {
  /// Emits the full notes list and re-emits whenever the table changes.
  Stream<List<Note>> watchNotes({required SortOrder sortOrder});
}

/// Drift-backed [INotesRepository]: streams the note table, mapping rows to
/// domain models and re-emitting on every change.
final class NotesRepositoryImpl implements INotesRepository {
  NotesRepositoryImpl({required this.database});

  /// Shared app-wide Drift database, injected via [Dependencies].
  final AppDatabase database;

  @override
  Stream<List<Note>> watchNotes({required SortOrder sortOrder}) {
    // Drift's `.watch()` returns a self-managing stream that is closed when the
    // listener cancels, satisfying the "streams must always close" rule.
    final query = database.select(database.noteTable)
      ..orderBy([
        // Pinned notes always float to the top, then the chosen order.
        (t) => OrderingTerm(expression: t.pinned, mode: OrderingMode.desc),
        _orderingFor(sortOrder),
      ]);
    return query.watch().map(
      (rows) => rows.map((row) => row.toModel()).toList(),
    );
  }

  // Translates the UI-level [SortOrder] into the matching Drift ordering term
  // applied after the pinned-first term above.
  OrderClauseGenerator<$NoteTableTable> _orderingFor(SortOrder sortOrder) =>
      switch (sortOrder) {
        SortOrder.createdDesc => (t) => OrderingTerm(
          expression: t.createdAt,
          mode: OrderingMode.desc,
        ),
        SortOrder.createdAsc => (t) => OrderingTerm(expression: t.createdAt),
        SortOrder.updatedDesc => (t) => OrderingTerm(
          expression: t.updatedAt,
          mode: OrderingMode.desc,
        ),
        SortOrder.titleAsc => (t) => OrderingTerm(expression: t.title),
      };
}
