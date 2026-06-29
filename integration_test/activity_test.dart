import 'package:claude_testing/src/common/dependencies/dependencies.dart';
import 'package:claude_testing/src/feature/activity/widgets/activity_heatmap.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'util/boot.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Activity heatmap end-to-end', () {
    late Dependencies deps;

    tearDown(() async => deps.database.close());

    testWidgets('renders the Activity header, subtitle and heatmap', (tester) async {
      // Pin English so assertions match intl_en.arb regardless of the host
      // device's locale (simulators here default to ru_TJ → Russian copy).
      tester.platformDispatcher.localesTestValue = const [Locale('en')];
      addTearDown(tester.platformDispatcher.clearLocalesTestValue);

      deps = await bootApp(tester);

      // Header + heatmap are part of the notes-list header in the real app.
      expect(find.text('Activity'), findsOneWidget);
      expect(find.byType(ActivityHeatmap), findsOneWidget);

      // Fresh in-memory DB has no notes, so the subtitle reports zero.
      expect(find.text('0 notes in the last year'), findsOneWidget);
      // Legend bounds confirm the grid itself mounted.
      expect(find.text('Less'), findsOneWidget);
      expect(find.text('More'), findsOneWidget);
    });
  });
}
