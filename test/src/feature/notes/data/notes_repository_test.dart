@Tags(['data'])
library;

import 'package:claude_testing/src/common/database/database.dart';
import 'package:claude_testing/src/common/model/sort_order.dart';
import 'package:claude_testing/src/feature/notes/data/note_mapper.dart';
import 'package:claude_testing/src/feature/notes/data/notes_repository.dart';
import 'package:claude_testing/src/feature/notes/models/note.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

Note _note({
  int id = Note.unsavedId,
  String title = '',
  String content = '',
  bool pinned = false,
  DateTime? createdAt,
  DateTime? updatedAt,
}) =>
    Note(
      id: id,
      title: title,
      content: content,
      pinned: pinned,
      createdAt: createdAt ?? DateTime(2026),
      updatedAt: updatedAt ?? DateTime(2026),
    );

void main() {
  // flutter_test gives drift's NativeDatabase the ffi bindings it needs.
  TestWidgetsFlutterBinding.ensureInitialized();

  group('NoteRowMapper', () {
    test('toModel copies every column onto the domain Note', () {
      final created = DateTime(2026, 1, 2, 3, 4);
      final updated = DateTime(2026, 5, 6, 7, 8);
      final row = NoteTableData(
        id: 7,
        title: 'Title',
        content: 'Body',
        pinned: true,
        createdAt: created,
        updatedAt: updated,
      );

      final model = row.toModel();

      expect(model.id, 7);
      expect(model.title, 'Title');
      expect(model.content, 'Body');
      expect(model.pinned, isTrue);
      expect(model.createdAt, created);
      expect(model.updatedAt, updated);
    });

    test('insert companion round-trips through an in-memory database', () async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);

      final original = _note(
        title: 'Round trip',
        content: 'persisted',
        pinned: true,
        createdAt: DateTime(2026, 2, 2),
        updatedAt: DateTime(2026, 2, 3),
      );
      await db.into(db.noteTable).insert(original.toInsertCompanion());

      final row = await db.select(db.noteTable).getSingle();
      final restored = row.toModel();

      // Auto-increment assigns a real id; the rest must survive untouched.
      expect(restored.isPersisted, isTrue);
      expect(restored.title, original.title);
      expect(restored.content, original.content);
      expect(restored.pinned, original.pinned);
      expect(restored.createdAt, original.createdAt);
      expect(restored.updatedAt, original.updatedAt);
    });
  });

  group('NotesRepositoryImpl.watchNotes', () {
    late AppDatabase db;
    late NotesRepositoryImpl repo;

    setUp(() {
      db = AppDatabase(NativeDatabase.memory());
      repo = NotesRepositoryImpl(database: db);
    });
    tearDown(() => db.close());

    test('emits an empty list when there are no notes', () async {
      expect(
        await repo.watchNotes(sortOrder: SortOrder.createdDesc).first,
        isEmpty,
      );
    });

    test('pins float to the top regardless of sort order', () async {
      await db.into(db.noteTable).insert(
            _note(title: 'plain', createdAt: DateTime(2026, 3, 1)).toInsertCompanion(),
          );
      await db.into(db.noteTable).insert(
            _note(title: 'pinned', pinned: true, createdAt: DateTime(2026, 1, 1))
                .toInsertCompanion(),
          );

      final notes = await repo.watchNotes(sortOrder: SortOrder.createdDesc).first;

      expect(notes, hasLength(2));
      expect(notes.first.title, 'pinned');
      expect(notes.first.pinned, isTrue);
    });

    test('titleAsc orders the non-pinned notes alphabetically', () async {
      for (final t in ['charlie', 'alpha', 'bravo']) {
        await db.into(db.noteTable).insert(_note(title: t).toInsertCompanion());
      }

      final notes = await repo.watchNotes(sortOrder: SortOrder.titleAsc).first;

      expect(notes.map((n) => n.title), ['alpha', 'bravo', 'charlie']);
    });

    test('createdDesc returns the newest note first', () async {
      await db.into(db.noteTable).insert(
            _note(title: 'old', createdAt: DateTime(2026, 1, 1)).toInsertCompanion(),
          );
      await db.into(db.noteTable).insert(
            _note(title: 'new', createdAt: DateTime(2026, 12, 31)).toInsertCompanion(),
          );

      final notes = await repo.watchNotes(sortOrder: SortOrder.createdDesc).first;

      expect(notes.first.title, 'new');
    });
  });
}
