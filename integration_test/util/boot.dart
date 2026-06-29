import 'package:claude_testing/main.dart';
import 'package:claude_testing/src/common/database/database.dart';
import 'package:claude_testing/src/common/dependencies/dependencies.dart';
import 'package:claude_testing/src/common/preferences/preferences_service.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Boots the real [DevNotesApp] on a throwaway in-memory database and pumps it
/// to a settled frame. Shared by every `integration_test/<feature>_test.dart`
/// so end-to-end flows exercise the production widget tree and repositories
/// without touching the on-disk database.
///
/// Returns the live [Dependencies] so a test can seed/inspect the database
/// directly and close it in `tearDown`.
Future<Dependencies> bootApp(WidgetTester tester) async {
  SharedPreferences.setMockInitialValues({});
  final dependencies = Dependencies(
    database: AppDatabase(NativeDatabase.memory()),
    preferences: await PreferencesService.create(),
  );
  await tester.pumpWidget(DevNotesApp(dependencies: dependencies));
  await tester.pumpAndSettle();
  return dependencies;
}
