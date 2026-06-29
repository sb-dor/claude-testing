@Tags(['widget'])
library;

import 'package:claude_testing/src/feature/notes/widgets/notes_config_widget.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../util/pump_screen.dart';

void main() {
  group('NotesConfigWidget', () {
    testWidgets('renders the empty state when the database is empty',
        (tester) async {
      final deps = await createTestDependencies();

      await tester.pumpScreen(const NotesConfigWidget(), dependencies: deps);
      await tester.pumpAndSettle();

      // App-bar title plus the localized empty-state copy from intl_en.arb.
      expect(find.text('Notes'), findsOneWidget);
      expect(find.text('No notes yet'), findsOneWidget);
      expect(find.text('Tap + to create your first note'), findsOneWidget);

      // Close inside the test body (like smoke_test): drift's in-memory watch
      // stream holds a pending Timer that the binding's end-of-test invariant
      // check would flag if the database were only closed in a later tearDown.
      await deps.database.close();
    });
  });
}
