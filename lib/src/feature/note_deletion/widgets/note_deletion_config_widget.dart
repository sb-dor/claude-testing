import 'package:flutter/material.dart';

import '../../../common/dependencies/dependencies.dart';
import '../controller/note_deletion_controller.dart';
import '../data/note_deletion_repository.dart';
import 'note_deletion_dialog_widget.dart';

/// Exposes the [NoteDeletionController] (and deletion config) to the subtree.
class NoteDeletionScope extends InheritedWidget {
  const NoteDeletionScope({
    required this.state,
    required super.child,
    super.key,
  });

  final NoteDeletionConfigWidgetState state;

  static NoteDeletionConfigWidgetState of(BuildContext context) {
    final widget = context
        .getElementForInheritedWidgetOfExactType<NoteDeletionScope>()
        ?.widget;
    assert(
      widget != null,
      'NoteDeletionScope was not found in the widget tree',
    );
    return (widget! as NoteDeletionScope).state;
  }

  @override
  bool updateShouldNotify(covariant NoteDeletionScope oldWidget) => false;
}

/// Owns the [NoteDeletionController] lifecycle and exposes the note id and the
/// success callback to the confirmation dialog.
class NoteDeletionConfigWidget extends StatefulWidget {
  const NoteDeletionConfigWidget({
    required this.noteId,
    required this.builder,
    this.onSuccessfullyDelete,
    super.key,
  });

  /// Id of the note this dialog will delete; read by the dialog via the scope.
  final int noteId;

  /// Builds the dialog content under the [NoteDeletionScope] (normally a
  /// [NoteDeletionDialogWidget]). Injected so the scope can wrap any child.
  final WidgetBuilder builder;

  /// Fired once the delete completes successfully, before the dialog pops — lets
  /// the caller (e.g. a detail screen) react, such as popping itself too.
  final VoidCallback? onSuccessfullyDelete;

  /// Opens the deletion confirmation dialog for the note with [noteId].
  ///
  /// The canonical entry point (the notes list calls this on the delete icon).
  /// Returns the [showDialog] future, which completes when the dialog is
  /// dismissed — whether by confirming the delete, cancelling, or tapping away.
  /// Success is reported through [onSuccessfullyDelete] / the in-dialog snackbar,
  /// not through this future's value (it resolves to `void`).
  static Future<void> show(
    BuildContext context, {
    required int noteId,
    VoidCallback? onSuccessfullyDelete,
  }) => showDialog<void>(
    context: context,
    builder: (_) => NoteDeletionConfigWidget(
      noteId: noteId,
      onSuccessfullyDelete: onSuccessfullyDelete,
      builder: (_) => const NoteDeletionDialogWidget(),
    ),
  );

  @override
  State<NoteDeletionConfigWidget> createState() =>
      NoteDeletionConfigWidgetState();
}

class NoteDeletionConfigWidgetState extends State<NoteDeletionConfigWidget> {
  /// Owned for this dialog's lifetime; created in [initState], disposed in
  /// [dispose]. The dialog reaches it through [NoteDeletionScope.of].
  late final NoteDeletionController noteDeletionController;

  /// Re-exposed to the dialog (which only has access to this state via the
  /// scope, not the widget's fields).
  int get noteId => widget.noteId;

  VoidCallback? get onSuccessfullyDelete => widget.onSuccessfullyDelete;

  @override
  void initState() {
    super.initState();
    // Build the controller from the live database rather than taking a repo
    // param — deletion has no UI state worth injecting a fake for here; tests
    // drive it through a real in-memory DB via the shared harness.
    final dependencies = Dependencies.of(context);
    noteDeletionController = NoteDeletionController(
      noteDeletionRepository: NoteDeletionRepositoryImpl(
        database: dependencies.database,
      ),
    );
  }

  @override
  void dispose() {
    noteDeletionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      NoteDeletionScope(state: this, child: widget.builder(context));
}
