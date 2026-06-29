@Tags(['controller'])
library;

import 'package:claude_testing/src/feature/note_creation/widgets/controllers/note_creation_data_controller.dart';
import 'package:claude_testing/src/feature/notes/models/note.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('NoteCreationDataController', () {
    late NoteCreationDataController controller;
    late int notifications;

    setUp(() {
      controller = NoteCreationDataController(Note.draft());
      notifications = 0;
      controller.addListener(() => notifications++);
    });

    tearDown(() => controller.dispose());

    test('setTitle updates the draft and notifies', () {
      controller.setTitle('Hello');
      expect(controller.draft.title, 'Hello');
      expect(notifications, 1);
    });

    test('setContent updates the draft and notifies', () {
      controller.setContent('Body text');
      expect(controller.draft.content, 'Body text');
      expect(notifications, 1);
    });

    test('setPinned updates the draft and notifies', () {
      controller.setPinned(true);
      expect(controller.draft.pinned, isTrue);
      expect(notifications, 1);
    });

    test('no-op edits do not notify (guards against rebuild loops)', () {
      controller.setTitle('Same');
      controller.setTitle('Same'); // unchanged -> ignored
      controller.setPinned(false); // already false -> ignored
      expect(notifications, 1);
    });
  });
}
