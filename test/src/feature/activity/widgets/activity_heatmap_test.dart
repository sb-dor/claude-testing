@Tags(['widget'])
library;

import 'package:claude_testing/src/common/dependencies/dependencies.dart';
import 'package:claude_testing/src/feature/activity/widgets/activity_config_widget.dart';
import 'package:claude_testing/src/feature/activity/widgets/activity_heatmap.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../util/pump_screen.dart';

void main() {
  late Dependencies deps;
  var dbClosed = false;

  setUp(() async {
    deps = await createTestDependencies();
    dbClosed = false;
  });
  // Idempotent: the DB-backed test closes early (see below) to flush the live
  // Drift stream's timer before the widget tree is torn down.
  tearDown(() async {
    if (!dbClosed) await deps.database.close();
  });

  /// Deterministic counts walking back from today, cycling so several intensity
  /// buckets render.
  Map<DateTime, int> sampleCounts() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return {
      for (var i = 0; i < 60; i++) today.subtract(Duration(days: i)): i % 6,
    };
  }

  testWidgets('ActivityHeatmap renders cells and the Less/More legend',
      (tester) async {
    await tester.pumpScreen(
      ActivityHeatmap(countsByDay: sampleCounts(), accent: const Color(0xFF39D353)),
      dependencies: deps,
    );
    await tester.pumpAndSettle();

    expect(find.byType(ActivityHeatmap), findsOneWidget);
    expect(find.text('Less'), findsOneWidget);
    expect(find.text('More'), findsOneWidget);
    // Grid + legend produce many day squares; ensure cells actually rendered.
    expect(find.byType(Container), findsWidgets);
  });

  testWidgets('ActivityConfigWidget renders the Activity header + heatmap',
      (tester) async {
    await tester.pumpScreen(const ActivityConfigWidget(), dependencies: deps);
    await tester.pumpAndSettle();

    expect(find.text('Activity'), findsOneWidget);
    // Empty in-memory DB → completed state with the heatmap (and its legend).
    expect(find.byType(ActivityHeatmap), findsOneWidget);
    expect(find.text('Less'), findsOneWidget);

    // Close the live DB stream now so no Drift timer outlives the widget tree's
    // disposal (mirrors smoke_test.dart).
    await deps.database.close();
    dbClosed = true;
  });
}
