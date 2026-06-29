import 'package:claude_testing/main.dart';
import 'package:claude_testing/src/common/database/database.dart';
import 'package:claude_testing/src/common/preferences/preferences_service.dart';
import 'package:claude_testing/src/common/dependencies/dependencies.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('boots into the notes screen showing the empty state', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final dependencies = Dependencies(
      database: AppDatabase(NativeDatabase.memory()),
      preferences: await PreferencesService.create(),
    );

    await tester.pumpWidget(DevNotesApp(dependencies: dependencies));
    await tester.pumpAndSettle();

    // App bar title + activity heatmap header render, and with no notes the
    // empty-state copy is shown.
    expect(find.text('Notes'), findsOneWidget);
    expect(find.text('Activity'), findsOneWidget);
    expect(find.text('No notes yet'), findsOneWidget);

    await dependencies.database.close();
  });
}
