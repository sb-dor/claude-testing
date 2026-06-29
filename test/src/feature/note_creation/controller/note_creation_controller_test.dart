@Tags(['controller'])
library;

import 'package:claude_testing/src/feature/note_creation/controller/note_creation_controller.dart';
import 'package:claude_testing/src/feature/note_creation/data/note_creation_repository.dart';
import 'package:claude_testing/src/feature/notes/models/note.dart';
import 'package:flutter_test/flutter_test.dart';

/// In-test fake: emulates the repository's insert-vs-update behaviour with an
/// artificial delay so the in-flight state is observable.
class _FakeNoteCreationRepository implements INoteCreationRepository {
  _FakeNoteCreationRepository({this.delay = const Duration(milliseconds: 40)});

  final Duration delay;
  int saveCount = 0;
  Note? lastSaved;

  @override
  Future<Note> save(Note note) async {
    saveCount++;
    lastSaved = note;
    if (delay > Duration.zero) await Future<void>.delayed(delay);
    // New drafts get a synthetic id; persisted notes round-trip unchanged.
    return note.isPersisted ? note : note.copyWith(id: 99);
  }
}

void main() {
  group('NoteCreationController', () {
    test('starts idle', () {
      final controller =
          NoteCreationController(noteCreationRepository: _FakeNoteCreationRepository());
      addTearDown(controller.dispose);
      expect(controller.state, isA<NoteCreation$IdleState>());
    });

    test('create: idle -> inProgress -> completed with a persisted note', () async {
      final repo = _FakeNoteCreationRepository();
      final controller = NoteCreationController(noteCreationRepository: repo);
      addTearDown(controller.dispose);

      String? message;
      controller.save(
        Note.draft().copyWith(title: 'Groceries'),
        savedMessage: 'Note saved',
        onMessage: (m) => message = m,
      );

      // Transitions to inProgress while the fake's delay is pending.
      await Future<void>.delayed(const Duration(milliseconds: 10));
      expect(controller.state, isA<NoteCreation$InProgressState>());

      // Resolves to completed once the save finishes.
      await Future<void>.delayed(const Duration(milliseconds: 60));
      final state = controller.state;
      expect(state, isA<NoteCreation$CompletedState>());
      final saved = (state as NoteCreation$CompletedState).note;
      expect(saved.isPersisted, isTrue, reason: 'new draft gets a real id');
      expect(saved.title, 'Groceries');
      expect(message, 'Note saved', reason: 'success callback fires once');
      expect(repo.saveCount, 1);
    });

    test('edit: persisted note saves and completes keeping its id', () async {
      final repo = _FakeNoteCreationRepository();
      final controller = NoteCreationController(noteCreationRepository: repo);
      addTearDown(controller.dispose);

      final existing = Note.draft().copyWith(id: 5, title: 'Old', content: 'Body');
      controller.save(existing.copyWith(title: 'New'), savedMessage: 'Note saved');

      await Future<void>.delayed(const Duration(milliseconds: 60));
      final state = controller.state;
      expect(state, isA<NoteCreation$CompletedState>());
      expect((state as NoteCreation$CompletedState).note.id, 5);
      expect(repo.lastSaved?.title, 'New');
    });

    test('Droppable: a second save during an in-flight one is dropped', () async {
      final repo = _FakeNoteCreationRepository(delay: const Duration(milliseconds: 80));
      final controller = NoteCreationController(noteCreationRepository: repo);
      addTearDown(controller.dispose);

      controller.save(Note.draft().copyWith(title: 'A'), savedMessage: 'saved');
      controller.save(Note.draft().copyWith(title: 'B'), savedMessage: 'saved');

      await Future<void>.delayed(const Duration(milliseconds: 160));
      expect(repo.saveCount, 1, reason: 'rapid double-tap writes only once');
      expect(repo.lastSaved?.title, 'A');
    });

    test('error: a throwing save transitions to error state', () async {
      final controller =
          NoteCreationController(noteCreationRepository: _ThrowingRepository());
      addTearDown(controller.dispose);

      controller.save(Note.draft().copyWith(title: 'x'), savedMessage: 'saved');
      await Future<void>.delayed(const Duration(milliseconds: 60));
      expect(controller.state, isA<NoteCreation$ErrorState>());
    });
  });
}

class _ThrowingRepository implements INoteCreationRepository {
  @override
  Future<Note> save(Note note) async {
    await Future<void>.delayed(const Duration(milliseconds: 10));
    throw Exception('boom');
  }
}
