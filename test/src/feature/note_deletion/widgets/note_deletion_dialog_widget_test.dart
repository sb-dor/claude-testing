@Tags(['widget'])
library;

import 'package:claude_testing/src/common/dependencies/dependencies.dart';
import 'package:claude_testing/src/feature/note_deletion/widgets/note_deletion_config_widget.dart';
import 'package:claude_testing/src/feature/notes/data/note_mapper.dart';
import 'package:claude_testing/src/feature/notes/models/note.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../util/pump_screen.dart';

void main() {
  group('Note deletion dialog', () {
    late Dependencies deps;

    setUp(() async => deps = await createTestDependencies());
    tearDown(() async => deps.database.close());

    // Inserts a note via the real DB and returns its id (deletion has no
    // creation repo of its own).
    Future<int> seedNote() {
      final now = DateTime.now();
      return deps.database.into(deps.database.noteTable).insert(
            Note(
              id: Note.unsavedId,
              title: 'Doomed note',
              content: 'goodbye',
              pinned: false,
              createdAt: now,
              updatedAt: now,
            ).toInsertCompanion(),
          );
    }

    testWidgets('confirms and deletes the scoped note', (tester) async {
      final id = await seedNote();

      await tester.pumpScreen(
        Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: ElevatedButton(
                onPressed: () =>
                    NoteDeletionConfigWidget.show(context, noteId: id),
                child: const Text('open'),
              ),
            ),
          ),
        ),
        dependencies: deps,
      );

      // Open the confirmation dialog.
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();

      // The confirm dialog renders its title and the destructive button.
      expect(find.text('Delete note'), findsOneWidget);
      expect(find.widgetWithText(FilledButton, 'Delete'), findsOneWidget);
      expect(find.widgetWithText(TextButton, 'Cancel'), findsOneWidget);

      // Confirm: the delete fires against the real in-memory DB.
      await tester.tap(find.widgetWithText(FilledButton, 'Delete'));
      await tester.pumpAndSettle();

      // The note is gone and the dialog has been popped.
      expect(await deps.database.select(deps.database.noteTable).get(), isEmpty);
      expect(find.text('Delete note'), findsNothing);
      expect(find.text('Note deleted'), findsOneWidget); // success snackbar

      // Drain the snackbar's auto-dismiss timer so the test ends clean.
      await tester.pump(const Duration(seconds: 5));
      await tester.pumpAndSettle();
    });

    testWidgets('cancel leaves the note in place', (tester) async {
      await seedNote();

      await tester.pumpScreen(
        Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: ElevatedButton(
                onPressed: () =>
                    NoteDeletionConfigWidget.show(context, noteId: 1),
                child: const Text('open'),
              ),
            ),
          ),
        ),
        dependencies: deps,
      );

      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      expect(find.text('Delete note'), findsOneWidget);

      await tester.tap(find.widgetWithText(TextButton, 'Cancel'));
      await tester.pumpAndSettle();

      expect(find.text('Delete note'), findsNothing);
      expect(
        await deps.database.select(deps.database.noteTable).get(),
        hasLength(1),
      );
    });
  });
}
