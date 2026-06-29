@Tags(['controller'])
library;

import 'package:claude_testing/src/feature/note_by_id/controller/note_by_id_controller.dart';
import 'package:claude_testing/src/feature/note_by_id/data/note_by_id_repository.dart';
import 'package:claude_testing/src/feature/notes/models/note.dart';
import 'package:flutter_test/flutter_test.dart';

/// In-test fake so the controller runs offline. Returns [note] on success, or
/// throws [error] to mimic a missing id / DB failure.
final class _FakeNoteByIdRepository implements INoteByIdRepository {
  _FakeNoteByIdRepository({this.note, this.error});

  final Note? note;
  final Object? error;

  /// Last id the controller asked for (lets the test assert it forwards `id`).
  int? requestedId;

  @override
  Future<Note> noteById(int id) async {
    requestedId = id;
    if (error != null) throw error!;
    final resolved = note;
    if (resolved == null) throw StateError('no note for id $id');
    return resolved;
  }
}

Note _sampleNote({int id = 1}) => Note(
      id: id,
      title: 'Title $id',
      content: 'Content $id',
      pinned: false,
      createdAt: DateTime(2024),
      updatedAt: DateTime(2024),
    );

void main() {
  group('NoteByIdController', () {
    test('load() resolves to completed carrying the fetched note', () async {
      final note = _sampleNote(id: 7);
      final repo = _FakeNoteByIdRepository(note: note);
      final controller = NoteByIdController(noteByIdRepository: repo);
      addTearDown(controller.dispose);

      controller.load(7);
      await pumpEventQueue();

      expect(repo.requestedId, 7);
      final state = controller.state;
      expect(state, isA<NoteById$CompletedState>());
      expect((state as NoteById$CompletedState).note, note);
    });

    test('load() of a missing id ends in the error state', () async {
      final repo = _FakeNoteByIdRepository(error: StateError('missing'));
      final controller = NoteByIdController(noteByIdRepository: repo);
      addTearDown(controller.dispose);

      controller.load(99);
      await pumpEventQueue();

      expect(controller.state, isA<NoteById$ErrorState>());
    });
  });
}
