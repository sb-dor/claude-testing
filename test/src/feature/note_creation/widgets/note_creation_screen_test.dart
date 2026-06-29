@Tags(['widget'])
library;

import 'package:claude_testing/src/common/dependencies/dependencies.dart';
import 'package:claude_testing/src/feature/note_creation/widgets/note_creation_config_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../util/pump_screen.dart';

void main() {
  late Dependencies deps;

  setUp(() async => deps = await createTestDependencies());
  tearDown(() async => deps.database.close());

  // Field keys defined inside the form (see note_creation_form.dart).
  const titleField = ValueKey('note_creation_title_field');
  const contentField = ValueKey('note_creation_content_field');

  testWidgets('renders the "New note" form for a null note', (tester) async {
    await tester.pumpScreen(const NoteCreationConfigWidget(), dependencies: deps);
    await tester.pumpAndSettle();

    expect(find.text('New note'), findsOneWidget);
    expect(find.text('Title'), findsOneWidget);
    expect(find.text('Content'), findsOneWidget);
    expect(find.text('Save'), findsOneWidget);
    expect(find.byKey(titleField), findsOneWidget);
    expect(find.byKey(contentField), findsOneWidget);
  });

  testWidgets('typing into the fields and tapping Save persists a new note',
      (tester) async {
    await tester.pumpScreen(const NoteCreationConfigWidget(), dependencies: deps);
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(titleField), 'My title');
    await tester.enterText(find.byKey(contentField), 'My content');
    await tester.pump();

    await tester.tap(find.text('Save'));
    // Drive the async save without pumpAndSettle (the success snackbar starts a
    // timer and the screen pops itself on completion).
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    final rows = await deps.database.select(deps.database.noteTable).get();
    expect(rows, hasLength(1));
    expect(rows.single.title, 'My title');
    expect(rows.single.content, 'My content');
  });
}
