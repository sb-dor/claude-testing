import 'package:flutter/material.dart';

import '../../../common/dependencies/dependencies.dart';
import '../../../common/model/sort_order.dart';
import '../../../common/preferences/preferences_service.dart';
import '../../../common/util/screen_size.dart';
import '../controller/notes_controller.dart';
import '../data/notes_repository.dart';
import 'desktop/notes_desktop_widget.dart';
import 'mobile/notes_mobile_widget.dart';

/// Exposes the [NotesController] to the notes subtree.
class NotesScope extends InheritedWidget {
  const NotesScope({required this.state, required super.child, super.key});

  /// The config widget's [State], through which descendants reach the controller
  /// and the current sort order.
  final NotesConfigWidgetState state;

  /// Looks up the nearest [NotesConfigWidgetState]; asserts if missing.
  static NotesConfigWidgetState of(BuildContext context) {
    final widget = context
        .getElementForInheritedWidgetOfExactType<NotesScope>()
        ?.widget;
    assert(widget != null, 'NotesScope was not found in the widget tree');
    return (widget! as NotesScope).state;
  }

  // The exposed [state] is a stable instance for the screen's lifetime, and
  // updates flow through the controller's own listenable — so this never needs
  // to notify dependents.
  @override
  bool updateShouldNotify(covariant NotesScope oldWidget) => false;
}

/// Root feature widget: owns the [NotesController] lifecycle, starts watching,
/// and re-watches whenever the persisted sort order changes.
class NotesConfigWidget extends StatefulWidget {
  const NotesConfigWidget({super.key});

  /// Pushes the notes screen (root entry point).
  static Future<void> open(BuildContext context) => Navigator.of(
    context,
  ).push(MaterialPageRoute<void>(builder: (_) => const NotesConfigWidget()));

  @override
  State<NotesConfigWidget> createState() => NotesConfigWidgetState();
}

class NotesConfigWidgetState extends State<NotesConfigWidget> {
  /// Owned by this state: created in [initState], disposed in [dispose].
  late final NotesController notesController;

  /// Shared preferences service; observed so a sort-order change re-watches.
  late final PreferencesService _preferences;

  @override
  void initState() {
    super.initState();
    final dependencies = Dependencies.of(context);
    _preferences = dependencies.preferences;
    // Build the repository from shared deps and hand it to the controller —
    // widgets never talk to the repository directly.
    notesController = NotesController(
      notesRepository: NotesRepositoryImpl(database: dependencies.database),
    );
    _startWatching();
    // Re-watch whenever the persisted sort order (or any pref) changes.
    _preferences.addListener(_startWatching);
  }

  /// Current persisted sort order (used by the retry action).
  SortOrder get sortOrderOrDefault => _preferences.sortOrder;

  void _startWatching() =>
      notesController.watch(sortOrder: _preferences.sortOrder);

  @override
  void dispose() {
    // Detach the listener before disposing so the callback never fires on a
    // disposed controller.
    _preferences.removeListener(_startWatching);
    notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => NotesScope(
    state: this,
    child: context.screenSizeMaybeWhen(
      orElse: () => const NotesMobileWidget(),
      desktop: () => const NotesDesktopWidget(),
    ),
  );
}
