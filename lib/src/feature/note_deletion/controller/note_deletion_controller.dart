import 'package:control/control.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../data/note_deletion_repository.dart';

part 'note_deletion_controller.freezed.dart';

/// Sealed UI state for the note-deletion flow.
///
/// The dialog starts in [NoteDeletion$IdleState] (confirm button enabled),
/// moves to [NoteDeletion$InProgressState] while the row is being removed
/// (spinner + locked dialog), and ends in [NoteDeletion$CompletedState] (the
/// dialog pops) or [NoteDeletion$ErrorState] (the failure is surfaced).
@freezed
sealed class NoteDeletionState with _$NoteDeletionState {
  /// Awaiting user confirmation.
  const factory NoteDeletionState.idle() = NoteDeletion$IdleState;

  /// Delete in flight.
  const factory NoteDeletionState.inProgress() = NoteDeletion$InProgressState;

  /// Note removed.
  const factory NoteDeletionState.completed() = NoteDeletion$CompletedState;

  /// Delete failed.
  const factory NoteDeletionState.error({Object? error}) =
      NoteDeletion$ErrorState;
}

/// Deletes a single note by id.
///
/// Uses [DroppableControllerHandler] so a confirmation tap while a delete is
/// already in flight is ignored, preventing duplicate deletions.
final class NoteDeletionController extends StateController<NoteDeletionState>
    with DroppableControllerHandler {
  NoteDeletionController({
    required this.noteDeletionRepository,
    super.initialState = const NoteDeletionState.idle(),
  });

  /// Write-side repository used to remove the row by id.
  final INoteDeletionRepository noteDeletionRepository;

  // ── Mutations ───────────────────────────────────────────────────────────────

  /// Deletes the note with [id]; on success notifies via [onMessage] with
  /// [deletedMessage] (the snackbar copy supplied by the caller).
  ///
  /// Wrapped in [handle], which under [DroppableControllerHandler] *drops* any
  /// call that arrives while a delete is still running — so a frantic
  /// double-tap on the confirm button cannot fire two deletes. The body emits
  /// `inProgress` before awaiting the repository, then `completed`; the
  /// [onMessage] callback only fires after the row is actually gone. Any thrown
  /// error is routed to the `error` handler, which emits [NoteDeletion$ErrorState]
  /// without invoking [onMessage].
  void delete(
    int id, {
    required String deletedMessage,
    void Function(String message)? onMessage,
  }) => handle(
    () async {
      setState(const NoteDeletionState.inProgress());
      await noteDeletionRepository.delete(id);
      setState(const NoteDeletionState.completed());
      onMessage?.call(deletedMessage);
    },
    error: (error, _) async => setState(NoteDeletionState.error(error: error)),
  );
}
