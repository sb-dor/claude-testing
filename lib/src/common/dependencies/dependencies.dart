import 'package:flutter/widgets.dart';

import '../database/database.dart';
import '../preferences/preferences_service.dart';

/// Application-wide dependency container.
///
/// Holds long-lived services (database, preferences). Repositories are built
/// from these by feature config widgets; widgets read them via
/// `Dependencies.of(context)` and pass them into repositories/controllers.
class Dependencies {
  Dependencies({required this.database, required this.preferences});

  final AppDatabase database;
  final PreferencesService preferences;

  /// Reads the nearest [Dependencies] from the widget tree.
  static Dependencies of(BuildContext context) => DependenciesScope.of(context);
}

/// [InheritedWidget] that exposes [Dependencies] to the subtree.
class DependenciesScope extends InheritedWidget {
  const DependenciesScope({
    required this.dependencies,
    required super.child,
    super.key,
  });

  final Dependencies dependencies;

  static Dependencies of(BuildContext context) {
    final scope = context
        .getElementForInheritedWidgetOfExactType<DependenciesScope>()
        ?.widget;
    assert(scope != null, 'DependenciesScope was not found in the widget tree');
    return (scope! as DependenciesScope).dependencies;
  }

  @override
  bool updateShouldNotify(covariant DependenciesScope oldWidget) =>
      dependencies != oldWidget.dependencies;
}
