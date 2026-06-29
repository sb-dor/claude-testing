import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'src/common/database/database.dart';
import 'src/common/dependencies/dependencies.dart';
import 'src/common/localization/generated/l10n.dart';
import 'src/common/preferences/preferences_service.dart';
import 'src/feature/notes/widgets/notes_config_widget.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final dependencies = Dependencies(
    database: AppDatabase(),
    preferences: await PreferencesService.create(),
  );
  runApp(DevNotesApp(dependencies: dependencies));
}

/// Root widget. Provides [Dependencies] to the tree and rebuilds the
/// [MaterialApp] when the persisted theme mode changes.
class DevNotesApp extends StatelessWidget {
  const DevNotesApp({required this.dependencies, super.key});

  final Dependencies dependencies;

  @override
  Widget build(BuildContext context) {
    return DependenciesScope(
      dependencies: dependencies,
      child: ListenableBuilder(
        listenable: dependencies.preferences,
        builder: (context, _) => MaterialApp(
          onGenerateTitle: (context) => Localization.of(context).appTitle,
          themeMode: dependencies.preferences.themeMode,
          // null ⇒ follow the device locale; the Settings screen overrides it.
          locale: dependencies.preferences.appLocale.toLocale(),
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
            useMaterial3: true,
          ),
          darkTheme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.green,
              brightness: Brightness.dark,
            ),
            useMaterial3: true,
          ),
          localizationsDelegates: const [
            Localization.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: Localization.delegate.supportedLocales,
          home: const NotesConfigWidget(),
        ),
      ),
    );
  }
}
