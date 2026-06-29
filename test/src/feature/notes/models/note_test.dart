@Tags(['model'])
library;

import 'package:claude_testing/src/feature/notes/models/note.dart';
import 'package:flutter_test/flutter_test.dart';

Note _note() => Note(
      id: 1,
      title: 'Title',
      content: 'Body',
      pinned: false,
      createdAt: DateTime(2026, 1, 1),
      updatedAt: DateTime(2026, 1, 2),
    );

void main() {
  group('Note model', () {
    test('draft() is an unsaved, blank note', () {
      final draft = Note.draft();
      expect(draft.id, Note.unsavedId);
      expect(draft.isPersisted, isFalse);
      expect(draft.title, isEmpty);
      expect(draft.content, isEmpty);
      expect(draft.pinned, isFalse);
    });

    test('isPersisted is true once the id is real', () {
      expect(_note().isPersisted, isTrue);
    });

    test('copyWith overrides only the given field', () {
      final a = _note();
      final b = a.copyWith(title: 'Changed', pinned: true);

      expect(b.title, 'Changed');
      expect(b.pinned, isTrue);
      // Untouched fields are preserved.
      expect(b.id, a.id);
      expect(b.content, a.content);
      expect(b.createdAt, a.createdAt);
      expect(b.updatedAt, a.updatedAt);
    });

    test('copyWith with no arguments returns an equal value', () {
      final a = _note();
      expect(a.copyWith(), a);
    });

    test('equality is structural and hashCode agrees', () {
      final a = _note();
      final b = _note();
      expect(a, b);
      expect(a.hashCode, b.hashCode);
    });

    test('differing fields break equality', () {
      final a = _note();
      expect(a, isNot(a.copyWith(content: 'Other')));
    });
  });
}
