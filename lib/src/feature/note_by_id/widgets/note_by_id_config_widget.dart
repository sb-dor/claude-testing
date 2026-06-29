import 'package:flutter/material.dart';

import '../../../common/dependencies/dependencies.dart';
import '../controller/note_by_id_controller.dart';
import '../data/note_by_id_repository.dart';
import 'note_by_id_edit_loader_widget.dart';

/// Exposes the [NoteByIdController] and the requested `noteId` to the subtree.
///
/// Carries the [State] (not the controller directly) so the loader body can
/// reach both the controller and the id for its retry action. Never notifies —
/// the loader rebuilds off the controller's state stream, not this scope.
class NoteByIdScope extends InheritedWidget {
  const NoteByIdScope({required this.state, required super.child, super.key});

  /// The owning state; holds the controller and the id under load.
  final NoteByIdConfigWidgetState state;

  /// Reads the nearest [NoteByIdScope]'s state. Asserts if absent.
  static NoteByIdConfigWidgetState of(BuildContext context) {
    final widget = context
        .getElementForInheritedWidgetOfExactType<NoteByIdScope>()
        ?.widget;
    assert(widget != null, 'NoteByIdScope was not found in the widget tree');
    return (widget! as NoteByIdScope).state;
  }

  @override
  bool updateShouldNotify(covariant NoteByIdScope oldWidget) => false;
}

/// Root feature widget: owns the [NoteByIdController] lifecycle and kicks off
/// the load for [noteId] as soon as it mounts.
///
/// This widget is the loader half of a two-step "open editor by id" flow: a
/// caller that holds only an id mounts it (as a modal dialog via [open]); it
/// resolves the full [Note], then the loader body hands off to
/// `NoteCreationConfigWidget` for the actual edit form.
class NoteByIdConfigWidget extends StatefulWidget {
  const NoteByIdConfigWidget({required this.noteId, super.key});

  /// Primary key of the note to load and edit.
  final int noteId;

  /// Shows the loader dialog; on success it hands off to the edit form.
  static Future<void> open(BuildContext context, {required int noteId}) =>
      showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (_) => NoteByIdConfigWidget(noteId: noteId),
      );

  @override
  State<NoteByIdConfigWidget> createState() => NoteByIdConfigWidgetState();
}

class NoteByIdConfigWidgetState extends State<NoteByIdConfigWidget> {
  late final NoteByIdController noteByIdController;

  /// Id under load (used by the retry action).
  int get noteId => widget.noteId;

  @override
  void initState() {
    super.initState();
    // Build the controller from the app database and fire the load immediately,
    // so the dialog is already fetching by the time its first frame paints.
    final dependencies = Dependencies.of(context);
    noteByIdController = NoteByIdController(
      noteByIdRepository: NoteByIdRepositoryImpl(
        database: dependencies.database,
      ),
    );
    noteByIdController.load(noteId);
  }

  @override
  void dispose() {
    noteByIdController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      NoteByIdScope(state: this, child: const NoteByIdEditLoaderWidget());
}
