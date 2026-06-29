@Tags(['controller'])
library;

import 'package:claude_testing/src/feature/note_deletion/controller/note_deletion_controller.dart';
import 'package:claude_testing/src/feature/note_deletion/data/note_deletion_repository.dart';
import 'package:flutter_test/flutter_test.dart';

/// In-test fake repository — records the ids it was asked to delete and can be
/// configured to throw, so the controller's state union can be exercised
/// offline without a database.
final class _FakeNoteDeletionRepository implements INoteDeletionRepository {
  _FakeNoteDeletionRepository({this.throwError = false});

  final bool throwError;
  final List<int> deletedIds = <int>[];

  @override
  Future<void> delete(int id) async {
    deletedIds.add(id);
    if (throwError) throw Exception('delete failed');
  }
}

void main() {
  group('NoteDeletionController', () {
    test('delete() walks idle → inProgress → completed and removes the id',
        () async {
      final repo = _FakeNoteDeletionRepository();
      final controller =
          NoteDeletionController(noteDeletionRepository: repo);
      addTearDown(controller.dispose);

      expect(controller.state, isA<NoteDeletion$IdleState>());

      controller.delete(7, deletedMessage: 'Note deleted');
      // setState(inProgress) runs synchronously before the awaited delete.
      expect(controller.state, isA<NoteDeletion$InProgressState>());

      await Future<void>.delayed(const Duration(milliseconds: 50));
      expect(controller.state, isA<NoteDeletion$CompletedState>());
      expect(repo.deletedIds, [7]);
    });

    test('delete() notifies onMessage with the success copy after completion',
        () async {
      final repo = _FakeNoteDeletionRepository();
      final controller =
          NoteDeletionController(noteDeletionRepository: repo);
      addTearDown(controller.dispose);

      String? message;
      controller.delete(
        3,
        deletedMessage: 'Note deleted',
        onMessage: (m) => message = m,
      );

      // Not fired until the delete actually resolves.
      expect(message, isNull);
      await Future<void>.delayed(const Duration(milliseconds: 50));
      expect(message, 'Note deleted');
      expect(controller.state, isA<NoteDeletion$CompletedState>());
    });

    test('delete() surfaces a repository failure as the error state', () async {
      final repo = _FakeNoteDeletionRepository(throwError: true);
      final controller =
          NoteDeletionController(noteDeletionRepository: repo);
      addTearDown(controller.dispose);

      String? message;
      controller.delete(
        1,
        deletedMessage: 'Note deleted',
        onMessage: (m) => message = m,
      );

      await Future<void>.delayed(const Duration(milliseconds: 50));
      final state = controller.state;
      expect(state, isA<NoteDeletion$ErrorState>());
      expect((state as NoteDeletion$ErrorState).error, isNotNull);
      // onMessage must NOT fire on the error path.
      expect(message, isNull);
    });
  });
}
