import 'package:claude_testing/src/common/dependencies/dependencies.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'util/boot.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Notes list end-to-end', () {
    late Dependencies deps;

    tearDown(() => deps.database.close());

    // The device/simulator locale is unknown; pin English so the assertions can
    // match the exact intl_en.arb strings.
    void useEnglish(WidgetTester tester) {
      // MaterialApp resolves from the `locales` list, so override that (not just
      // the single `locale`) or the device's own locale wins.
      tester.platformDispatcher.localesTestValue = const [Locale('en')];
      addTearDown(tester.platformDispatcher.clearLocalesTestValue);
    }

    testWidgets('boots into the notes screen and shows the empty state',
        (tester) async {
      useEnglish(tester);
      deps = await bootApp(tester);

      // App-bar title, the activity heatmap header, and the empty-state copy
      // all render on a fresh in-memory database.
      expect(find.text('Notes'), findsOneWidget);
      expect(find.text('Activity'), findsOneWidget);
      expect(find.text('No notes yet'), findsOneWidget);
      expect(find.text('Tap + to create your first note'), findsOneWidget);
    });

    testWidgets('the sort menu opens and lists every order', (tester) async {
      useEnglish(tester);
      deps = await bootApp(tester);

      await tester.tap(find.byTooltip('Sort'));
      await tester.pumpAndSettle();

      // Each SortOrder's localized label is offered in the popup.
      expect(find.text('Newest first'), findsOneWidget);
      expect(find.text('Oldest first'), findsOneWidget);
      expect(find.text('Recently edited'), findsOneWidget);
      expect(find.text('Title A–Z'), findsOneWidget);
    });
  });
}
