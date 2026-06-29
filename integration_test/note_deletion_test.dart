import 'package:claude_testing/src/feature/notes/data/note_mapper.dart';
import 'package:claude_testing/src/feature/notes/models/note.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'util/boot.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Note deletion end-to-end', () {
    testWidgets('deletes a note from the list via the confirm dialog',
        (tester) async {
      // Pin the locale to English so the assertions match the en strings,
      // regardless of the host platform locale (this machine resolves to ru).
      tester.platformDispatcher.localesTestValue = const <Locale>[Locale('en')];
      addTearDown(tester.platformDispatcher.clearLocalesTestValue);

      final deps = await bootApp(tester);
      // Push the locale change into the already-built app, then settle.
      tester.binding.handleLocaleChanged();
      await tester.pumpAndSettle();
      addTearDown(() => deps.database.close());

      // Seed a note straight into the DB; the list watches reactively, so it
      // appears once the table re-emits.
      final now = DateTime.now();
      await deps.database.into(deps.database.noteTable).insert(
            Note(
              id: Note.unsavedId,
              title: 'Groceries',
              content: 'milk, eggs',
              pinned: false,
              createdAt: now,
              updatedAt: now,
            ).toInsertCompanion(),
          );
      await tester.pumpAndSettle();

      expect(find.text('Groceries'), findsOneWidget);

      // The real delete affordance is the trailing delete icon on the card.
      // The activity-heatmap header is tall, so the card can sit below the fold
      // on the small test surface — bring it into view before tapping.
      final deleteIcon = find.byIcon(Icons.delete_outline).first;
      await tester.ensureVisible(deleteIcon);
      await tester.pumpAndSettle();
      await tester.tap(deleteIcon);
      await tester.pumpAndSettle();

      // Confirmation dialog appears.
      expect(find.text('Delete note'), findsOneWidget);

      // Confirm.
      await tester.tap(find.widgetWithText(FilledButton, 'Delete'));
      await tester.pumpAndSettle();

      // The note is gone and the success message is shown.
      expect(find.text('Groceries'), findsNothing);
      expect(find.text('Note deleted'), findsOneWidget);
      expect(
        await deps.database.select(deps.database.noteTable).get(),
        isEmpty,
      );
    });
  });
}
