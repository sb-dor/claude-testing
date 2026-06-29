import 'package:claude_testing/src/common/database/database.dart';
import 'package:claude_testing/src/common/dependencies/dependencies.dart';
import 'package:claude_testing/src/common/localization/generated/l10n.dart';
import 'package:claude_testing/src/common/preferences/preferences_service.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Shared widget-test harness.
///
/// Feature widgets in this app are DB-backed and fully offline (no network), so
/// tests run the **real** repositories against an in-memory Drift database
/// instead of hand-written fakes — faster to write and faithful to production.
/// Controller-only state-transition tests should still use small in-test fakes;
/// this harness is for pumping widgets/screens.

/// Builds [Dependencies] backed by a fresh in-memory database and empty
/// preferences. Each call is fully isolated — dispose the database in
/// `tearDown` via [Dependencies.database] `.close()`.
Future<Dependencies> createTestDependencies() async {
  // Mock SharedPreferences so PreferencesService.create() resolves without a
  // platform channel.
  SharedPreferences.setMockInitialValues({});
  return Dependencies(
    database: AppDatabase(NativeDatabase.memory()),
    preferences: await PreferencesService.create(),
  );
}

extension PumpScreenX on WidgetTester {
  /// Pumps [child] inside a localized [MaterialApp] with [dependencies] exposed
  /// through a [DependenciesScope] — the same wiring `DevNotesApp` provides, so
  /// any feature config widget resolves its repositories normally.
  ///
  /// Does a single [pump]; callers should `pump`/`pumpAndSettle` afterwards to
  /// flush the repositories' async loads.
  Future<void> pumpScreen(
    Widget child, {
    required Dependencies dependencies,
  }) async {
    await pumpWidget(
      DependenciesScope(
        dependencies: dependencies,
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          localizationsDelegates: const [
            Localization.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: Localization.delegate.supportedLocales,
          home: child,
        ),
      ),
    );
    await pump();
  }
}
