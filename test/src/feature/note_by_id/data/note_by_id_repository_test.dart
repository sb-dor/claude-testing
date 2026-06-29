@Tags(['data'])
library;

import 'package:claude_testing/src/common/database/database.dart';
import 'package:claude_testing/src/feature/note_by_id/data/note_by_id_repository.dart';
import 'package:claude_testing/src/feature/note_creation/data/note_creation_repository.dart';
import 'package:claude_testing/src/feature/notes/models/note.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('NoteByIdRepository data', () {
    late AppDatabase database;
    late NoteByIdRepositoryImpl repository;

    setUp(() {
      database = AppDatabase(NativeDatabase.memory());
      repository = NoteByIdRepositoryImpl(database: database);
    });
    tearDown(() => database.close());

    test('returns the inserted note for its id', () async {
      // Seed through the real write path so the row matches production shape.
      final saved = await NoteCreationRepositoryImpl(database: database).save(
        Note(
          id: Note.unsavedId,
          title: 'Groceries',
          content: 'Milk and eggs',
          pinned: false,
          createdAt: DateTime(2024),
          updatedAt: DateTime(2024),
        ),
      );

      final fetched = await repository.noteById(saved.id);

      expect(fetched.id, saved.id);
      expect(fetched.title, 'Groceries');
      expect(fetched.content, 'Milk and eggs');
    });

    test('throws when no row matches the id (real contract)', () {
      // `getSingle()` throws on an absent row — the controller maps this to its
      // error state.
      expect(repository.noteById(424242), throwsA(anything));
    });
  });
}
