import 'package:flutter/material.dart';

import '../../../common/dependencies/dependencies.dart';
import '../../../common/util/screen_size.dart';
import '../controller/settings_controller.dart';
import '../data/settings_repository.dart';
import 'desktop/settings_desktop_widget.dart';
import 'mobile/settings_mobile_widget.dart';

/// Exposes the [SettingsController] to the settings subtree.
class SettingsScope extends InheritedWidget {
  const SettingsScope({required this.state, required super.child, super.key});

  /// The config widget's [State], through which descendants reach the controller.
  final SettingsConfigWidgetState state;

  /// Looks up the nearest [SettingsConfigWidgetState]; asserts if missing.
  static SettingsConfigWidgetState of(BuildContext context) {
    final widget = context
        .getElementForInheritedWidgetOfExactType<SettingsScope>()
        ?.widget;
    assert(widget != null, 'SettingsScope was not found in the widget tree');
    return (widget! as SettingsScope).state;
  }

  // The exposed [state] is stable for the screen's lifetime and updates flow
  // through the controller's own listenable — so this never notifies dependents.
  @override
  bool updateShouldNotify(covariant SettingsScope oldWidget) => false;
}

/// Root feature widget: owns the [SettingsController] lifecycle and starts
/// watching the persisted settings.
class SettingsConfigWidget extends StatefulWidget {
  const SettingsConfigWidget({super.key});

  /// Pushes the settings screen (entry point from the notes app bar).
  static Future<void> open(BuildContext context) => Navigator.of(
    context,
  ).push(MaterialPageRoute<void>(builder: (_) => const SettingsConfigWidget()));

  @override
  State<SettingsConfigWidget> createState() => SettingsConfigWidgetState();
}

class SettingsConfigWidgetState extends State<SettingsConfigWidget> {
  /// Owned by this state: created in [initState], disposed in [dispose].
  late final SettingsController settingsController;

  @override
  void initState() {
    super.initState();
    final dependencies = Dependencies.of(context);
    // Build the repository from shared deps and hand it to the controller —
    // widgets never talk to the repository (or PreferencesService) directly.
    settingsController = SettingsController(
      settingsRepository: SettingsRepositoryImpl(
        preferences: dependencies.preferences,
      ),
    );
    settingsController.watch();
  }

  @override
  void dispose() {
    settingsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => SettingsScope(
    state: this,
    child: context.screenSizeMaybeWhen(
      orElse: () => const SettingsMobileWidget(),
      desktop: () => const SettingsDesktopWidget(),
    ),
  );
}
