import 'package:flutter/material.dart';

import '../../../common/dependencies/dependencies.dart';
import '../../../common/util/screen_size.dart';
import '../../notes/models/note.dart';
import '../controller/note_creation_controller.dart';
import '../data/note_creation_repository.dart';
import 'controllers/note_creation_data_controller.dart';
import 'desktop/note_creation_desktop_widget.dart';
import 'mobile/note_creation_mobile_widget.dart';

/// Exposes the [NoteCreationConfigWidgetState] (and its controllers) to the
/// creation subtree.
class NoteCreationScope extends InheritedWidget {
  const NoteCreationScope({
    required this.state,
    required super.child,
    super.key,
  });

  final NoteCreationConfigWidgetState state;

  static NoteCreationConfigWidgetState of(BuildContext context) {
    final widget = context
        .getElementForInheritedWidgetOfExactType<NoteCreationScope>()
        ?.widget;
    assert(
      widget != null,
      'NoteCreationScope was not found in the widget tree',
    );
    return (widget! as NoteCreationScope).state;
  }

  @override
  bool updateShouldNotify(covariant NoteCreationScope oldWidget) => false;
}

/// Root of the create/edit feature: owns the async [NoteCreationController] and
/// the form [NoteCreationDataController] lifecycles.
///
/// A `null` [note] opens a blank draft (create); a non-null [note] pre-fills the
/// form (edit). Which path runs at save time is decided by the repository.
class NoteCreationConfigWidget extends StatefulWidget {
  const NoteCreationConfigWidget({this.note, super.key});

  /// The note to edit, or `null` to create a new one.
  final Note? note;

  /// Pushes the create/edit screen. Pass [note] to edit an existing one.
  static Future<void> open(BuildContext context, {Note? note}) =>
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => NoteCreationConfigWidget(note: note),
        ),
      );

  @override
  State<NoteCreationConfigWidget> createState() =>
      NoteCreationConfigWidgetState();
}

class NoteCreationConfigWidgetState extends State<NoteCreationConfigWidget> {
  late final NoteCreationController noteCreationController;
  late final NoteCreationDataController dataController;

  /// Whether the form opened in edit mode (drives the title/label copy).
  bool get isEditing => widget.note != null;

  @override
  void initState() {
    super.initState();
    final dependencies = Dependencies.of(context);
    dataController = NoteCreationDataController(widget.note ?? Note.draft());
    noteCreationController = NoteCreationController(
      noteCreationRepository: NoteCreationRepositoryImpl(
        database: dependencies.database,
      ),
    );
  }

  /// Persists the current draft, surfacing [savedMessage] on success.
  void save({
    required String savedMessage,
    void Function(String message)? onMessage,
  }) => noteCreationController.save(
    dataController.draft,
    savedMessage: savedMessage,
    onMessage: onMessage,
  );

  @override
  void dispose() {
    noteCreationController.dispose();
    dataController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => NoteCreationScope(
    state: this,
    child: context.screenSizeMaybeWhen(
      orElse: () => const NoteCreationMobileWidget(),
      desktop: () => const NoteCreationDesktopWidget(),
    ),
  );
}
