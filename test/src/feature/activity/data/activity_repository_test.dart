@Tags(['data'])
library;

import 'package:claude_testing/src/common/database/database.dart';
import 'package:claude_testing/src/feature/activity/data/activity_repository.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ActivityRepositoryImpl', () {
    late AppDatabase db;
    late ActivityRepositoryImpl repo;

    setUp(() {
      db = AppDatabase(NativeDatabase.memory());
      repo = ActivityRepositoryImpl(database: db);
    });

    tearDown(() async => db.close());

    Future<void> insertNote(DateTime createdAt) => db.into(db.noteTable).insert(
          NoteTableCompanion.insert(createdAt: createdAt, updatedAt: createdAt),
        );

    test('emits an empty map when there are no notes', () async {
      expect(await repo.watchDailyCounts().first, isEmpty);
    });

    test('aggregates note counts by local-midnight day', () async {
      // Two notes on Jun 1 (different times collapse to one bucket), one Jun 2.
      await insertNote(DateTime(2026, 6, 1, 9));
      await insertNote(DateTime(2026, 6, 1, 23, 30));
      await insertNote(DateTime(2026, 6, 2, 8));

      final counts = await repo.watchDailyCounts().first;

      expect(counts[DateTime(2026, 6, 1)], 2);
      expect(counts[DateTime(2026, 6, 2)], 1);
      expect(counts, hasLength(2));
    });

    test('re-emits when the notes table changes', () async {
      final stream = repo.watchDailyCounts();
      final emissions = <Map<DateTime, int>>[];
      final sub = stream.listen(emissions.add);

      await insertNote(DateTime(2026, 6, 1, 10));
      await Future<void>.delayed(const Duration(milliseconds: 50));

      expect(emissions.last[DateTime(2026, 6, 1)], 1);
      await sub.cancel();
    });
  });
}
