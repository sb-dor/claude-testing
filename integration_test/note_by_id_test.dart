import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'package:claude_testing/src/common/dependencies/dependencies.dart';
import 'package:claude_testing/src/feature/note_creation/data/note_creation_repository.dart';
import 'package:claude_testing/src/feature/notes/models/note.dart';

import 'util/boot.dart';

/// Pumps frames until [finder] matches or the budget runs out. `pumpAndSettle`
/// only waits on scheduled frames, not on the repositories' bare DB Futures, so
/// this gives those async reads/writes time to resolve and rebuild.
Future<void> _pumpUntilFound(
  WidgetTester tester,
  Finder finder, {
  int tries = 40,
}) async {
  for (var i = 0; i < tries && finder.evaluate().isEmpty; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
  await tester.pumpAndSettle();
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  late Dependencies deps;
  tearDown(() => deps.database.close());

  testWidgets('open a note by id from the list, edit it, and see the change',
      (tester) async {
    // Pin the locale to English so the assertions match regardless of the host
    // device locale (the real app follows the platform locale).
    tester.platformDispatcher.localesTestValue = const [Locale('en')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);

    deps = await bootApp(tester);

    // Seed one note through the real write path, then let the list's watch
    // stream surface it.
    await NoteCreationRepositoryImpl(database: deps.database).save(
      Note(
        id: Note.unsavedId,
        title: 'Reminder',
        content: 'Original content',
        pinned: false,
        createdAt: DateTime(2024),
        updatedAt: DateTime(2024),
      ),
    );
    await _pumpUntilFound(tester, find.text('Reminder'));

    // The note card is in the list (below the activity-heatmap header, so make
    // sure it is scrolled into the viewport before tapping it).
    expect(find.text('Reminder'), findsOneWidget);
    expect(find.text('Original content'), findsOneWidget);
    await tester.ensureVisible(find.byType(ListTile));
    await tester.pumpAndSettle();

    // Tapping the card opens the by-id loader, which hands off to the editor
    // once the async load resolves.
    await tester.tap(find.byType(ListTile));
    await _pumpUntilFound(tester, find.text('Edit note'));

    // Edit form opened in edit mode with the existing content loaded.
    expect(find.text('Edit note'), findsOneWidget);
    expect(find.text('Original content'), findsOneWidget);

    // Change the content and save.
    await tester.enterText(find.text('Original content'), 'Updated content');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save'));
    // Save persists, the form pops, and the list's watch stream re-emits.
    await _pumpUntilFound(tester, find.text('Updated content'));

    // Back on the list, the card reflects the edited content.
    expect(find.text('Reminder'), findsOneWidget);
    expect(find.text('Updated content'), findsOneWidget);
    expect(find.text('Original content'), findsNothing);
  });
}
