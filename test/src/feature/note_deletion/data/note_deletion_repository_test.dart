@Tags(['data'])
library;

import 'package:claude_testing/src/common/database/database.dart';
import 'package:claude_testing/src/feature/note_deletion/data/note_deletion_repository.dart';
import 'package:claude_testing/src/feature/notes/data/note_mapper.dart';
import 'package:claude_testing/src/feature/notes/models/note.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('NoteDeletionRepositoryImpl', () {
    late AppDatabase database;
    late NoteDeletionRepositoryImpl repository;

    setUp(() {
      database = AppDatabase(NativeDatabase.memory());
      repository = NoteDeletionRepositoryImpl(database: database);
    });

    tearDown(() => database.close());

    test('delete() removes the row for the given id', () async {
      final now = DateTime.now();
      final id = await database.into(database.noteTable).insert(
            Note(
              id: Note.unsavedId,
              title: 'Doomed',
              content: 'delete me',
              pinned: false,
              createdAt: now,
              updatedAt: now,
            ).toInsertCompanion(),
          );

      // Sanity: the note exists before deletion.
      expect(await database.select(database.noteTable).get(), hasLength(1));

      await repository.delete(id);

      expect(await database.select(database.noteTable).get(), isEmpty);
    });

    test('delete() only removes the targeted note', () async {
      final now = DateTime.now();
      Future<int> insert(String title) =>
          database.into(database.noteTable).insert(
                Note(
                  id: Note.unsavedId,
                  title: title,
                  content: '',
                  pinned: false,
                  createdAt: now,
                  updatedAt: now,
                ).toInsertCompanion(),
              );

      final keepId = await insert('Keep');
      final dropId = await insert('Drop');

      await repository.delete(dropId);

      final rows = await database.select(database.noteTable).get();
      expect(rows, hasLength(1));
      expect(rows.single.id, keepId);
      expect(rows.single.title, 'Keep');
    });
  });
}
