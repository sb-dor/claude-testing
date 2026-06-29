import 'package:control/control.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../notes/models/note.dart';
import '../data/note_creation_repository.dart';

part 'note_creation_controller.freezed.dart';

@freezed
sealed class NoteCreationState with _$NoteCreationState {
  /// No save attempted yet.
  const factory NoteCreationState.idle() = NoteCreation$IdleState;

  /// A save is in flight.
  const factory NoteCreationState.inProgress() = NoteCreation$InProgressState;

  /// Save succeeded; carries the persisted note.
  const factory NoteCreationState.completed({required Note note}) =
      NoteCreation$CompletedState;

  /// Save failed.
  const factory NoteCreationState.error({Object? error}) =
      NoteCreation$ErrorState;
}

/// Persists a note draft (create or update). Uses [DroppableControllerHandler]
/// so rapid taps on Save don't enqueue duplicate writes — the second is dropped
/// while the first is still running.
final class NoteCreationController extends StateController<NoteCreationState>
    with DroppableControllerHandler {
  NoteCreationController({
    required this.noteCreationRepository,
    super.initialState = const NoteCreationState.idle(),
  });

  final INoteCreationRepository noteCreationRepository;

  /// Saves [draft], then reports [savedMessage] via [onMessage] on success.
  ///
  /// The controller has no [BuildContext], so the localized message is resolved
  /// by the widget and passed in. The same method covers both create and edit:
  /// [INoteCreationRepository.save] inserts or updates based on
  /// [Note.isPersisted], so the controller needn't distinguish the two.
  ///
  /// Wrapped in [handle] (from [DroppableControllerHandler]): a save fired while
  /// one is already running is dropped, so a double-tap never writes twice.
  void save(
    Note draft, {
    required String savedMessage,
    void Function(String message)? onMessage,
  }) => handle(
    () async {
      setState(const NoteCreationState.inProgress());
      final saved = await noteCreationRepository.save(draft);
      setState(NoteCreationState.completed(note: saved));
      // Fire the success callback only after the write resolved, so the widget
      // shows "Note saved" exactly once on a real persist.
      onMessage?.call(savedMessage);
      // Any throw routes here and surfaces as an error state for the widget.
    },
    error: (error, _) async => setState(NoteCreationState.error(error: error)),
  );
}
