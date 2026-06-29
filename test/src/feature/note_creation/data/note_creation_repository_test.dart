@Tags(['data'])
library;

import 'package:claude_testing/src/common/database/database.dart';
import 'package:claude_testing/src/feature/note_creation/data/note_creation_repository.dart';
import 'package:claude_testing/src/feature/notes/models/note.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('NoteCreationRepositoryImpl', () {
    late AppDatabase database;
    late NoteCreationRepositoryImpl repository;

    setUp(() {
      database = AppDatabase(NativeDatabase.memory());
      repository = NoteCreationRepositoryImpl(database: database);
    });

    tearDown(() => database.close());

    test('save inserts a new draft and assigns a real id', () async {
      final saved = await repository.save(
        Note.draft().copyWith(title: 'Hello', content: 'World', pinned: true),
      );

      expect(saved.isPersisted, isTrue);
      expect(saved.id, isNot(Note.unsavedId));

      // The row is actually persisted.
      final rows = await database.select(database.noteTable).get();
      expect(rows, hasLength(1));
      expect(rows.single.title, 'Hello');
      expect(rows.single.content, 'World');
      expect(rows.single.pinned, isTrue);
    });

    test('save stamps a new draft so createdAt == updatedAt', () async {
      final saved = await repository.save(Note.draft().copyWith(title: 'a'));
      // A fresh insert stamps both timestamps to the same `now`.
      expect(saved.createdAt, saved.updatedAt);
      // The row persists at (DB second-granularity) the same instant.
      final rows = await database.select(database.noteTable).get();
      expect(
        rows.single.createdAt.millisecondsSinceEpoch ~/ 1000,
        saved.createdAt.millisecondsSinceEpoch ~/ 1000,
      );
    });
  });
}
