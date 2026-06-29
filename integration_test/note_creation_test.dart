import 'package:claude_testing/src/common/dependencies/dependencies.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'util/boot.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  late Dependencies deps;
  tearDown(() async => deps.database.close());

  testWidgets('create a note end-to-end: FAB -> form -> Save -> list',
      (tester) async {
    // Force English so assertions are locale-stable regardless of the host
    // device locale (e.g. the simulator may default to Russian).
    tester.platformDispatcher
      ..localeTestValue = const Locale('en')
      ..localesTestValue = const [Locale('en')];
    addTearDown(() {
      tester.platformDispatcher
        ..clearLocaleTestValue()
        ..clearLocalesTestValue();
    });

    deps = await bootApp(tester);
    await tester.pumpAndSettle();

    // Start on the notes screen with no notes yet.
    expect(find.text('Notes'), findsOneWidget);
    expect(find.text('No notes yet'), findsOneWidget);

    // Open the creation screen via the create affordance (FAB on mobile /
    // labelled button on desktop), targeted by its add icon.
    await tester.tap(find.byIcon(Icons.add).first);
    await tester.pumpAndSettle();
    expect(find.text('New note'), findsOneWidget);

    // Fill in the form.
    await tester.enterText(
      find.byKey(const ValueKey('note_creation_title_field')),
      'Buy milk',
    );
    await tester.enterText(
      find.byKey(const ValueKey('note_creation_content_field')),
      'Two litres of oat milk',
    );
    await tester.pump();

    // Save and return to the list.
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    // The new note now appears in the notes list.
    expect(find.text('Buy milk'), findsOneWidget);
    expect(find.text('No notes yet'), findsNothing);
  });
}
