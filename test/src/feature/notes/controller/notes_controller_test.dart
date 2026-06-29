@Tags(['controller'])
library;

import 'dart:async';

import 'package:claude_testing/src/common/model/sort_order.dart';
import 'package:claude_testing/src/feature/notes/controller/notes_controller.dart';
import 'package:claude_testing/src/feature/notes/data/notes_repository.dart';
import 'package:claude_testing/src/feature/notes/models/note.dart';
import 'package:flutter_test/flutter_test.dart';

/// In-test fake: returns whatever the test feeds it, with control over the
/// stream so we can drive emits/errors deterministically.
class _FakeNotesRepository implements INotesRepository {
  _FakeNotesRepository(this._stream);

  final Stream<List<Note>> _stream;
  SortOrder? lastSortOrder;

  @override
  Stream<List<Note>> watchNotes({required SortOrder sortOrder}) {
    lastSortOrder = sortOrder;
    return _stream;
  }
}

Note _note(int id, String title) => Note(
      id: id,
      title: title,
      content: '',
      pinned: false,
      createdAt: DateTime(2026, 1, id),
      updatedAt: DateTime(2026, 1, id),
    );

/// Drains the controller's sequential event queue + pending microtasks.
Future<void> _settle() => Future<void>.delayed(const Duration(milliseconds: 20));

void main() {
  group('NotesController', () {
    test('starts in the idle state', () {
      final controller = NotesController(
        notesRepository: _FakeNotesRepository(const Stream.empty()),
      );
      addTearDown(controller.dispose);

      expect(controller.state, isA<Notes$IdleState>());
    });

    test('watch() transitions idle → inProgress → completed with data', () async {
      final notes = [_note(1, 'a'), _note(2, 'b')];
      final controller = NotesController(
        notesRepository: _FakeNotesRepository(Stream.value(notes)),
      );
      addTearDown(controller.dispose);

      // Record every state the controller publishes.
      final seen = <NotesState>[controller.state];
      controller.addListener(() => seen.add(controller.state));

      controller.watch(sortOrder: SortOrder.createdDesc);
      await _settle();

      expect(seen.first, isA<Notes$IdleState>());
      expect(seen.any((s) => s is Notes$InProgressState), isTrue);

      final state = controller.state;
      expect(state, isA<Notes$CompletedState>());
      expect((state as Notes$CompletedState).notes, notes);
    });

    test('forwards the requested sort order to the repository', () async {
      final repo = _FakeNotesRepository(Stream.value(const <Note>[]));
      final controller = NotesController(notesRepository: repo);
      addTearDown(controller.dispose);

      controller.watch(sortOrder: SortOrder.titleAsc);
      await _settle();

      expect(repo.lastSortOrder, SortOrder.titleAsc);
    });

    test('re-emits when the underlying stream pushes a new list', () async {
      final controller_ = StreamController<List<Note>>();
      addTearDown(controller_.close);
      final controller = NotesController(
        notesRepository: _FakeNotesRepository(controller_.stream),
      );
      addTearDown(controller.dispose);

      controller.watch(sortOrder: SortOrder.createdDesc);
      await _settle();

      controller_.add([_note(1, 'first')]);
      await _settle();
      expect((controller.state as Notes$CompletedState).notes, hasLength(1));

      controller_.add([_note(1, 'first'), _note(2, 'second')]);
      await _settle();
      expect((controller.state as Notes$CompletedState).notes, hasLength(2));
    });

    test('watch() ends in an error state when the stream errors', () async {
      final controller = NotesController(
        notesRepository:
            _FakeNotesRepository(Stream<List<Note>>.error(StateError('boom'))),
      );
      addTearDown(controller.dispose);

      controller.watch(sortOrder: SortOrder.createdDesc);
      await _settle();

      final state = controller.state;
      expect(state, isA<Notes$ErrorState>());
      expect((state as Notes$ErrorState).error, isA<StateError>());
    });
  });
}
