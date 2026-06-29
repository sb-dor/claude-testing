import 'package:control/control.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../notes/models/note.dart';
import '../data/note_by_id_repository.dart';

part 'note_by_id_controller.freezed.dart';

/// State machine for a single by-id load: `idle → inProgress → completed | error`.
///
/// The loader UI maps each variant to a visual: a spinner for idle/inProgress,
/// the resolved [Note] hand-off for completed, and an error+retry panel for
/// error (see `note_by_id_edit_loader_widget.dart`).
@freezed
sealed class NoteByIdState with _$NoteByIdState {
  /// Nothing requested yet — the initial state before [NoteByIdController.load].
  const factory NoteByIdState.idle() = NoteById$IdleState;

  /// Load in flight; the UI shows a spinner.
  const factory NoteByIdState.inProgress() = NoteById$InProgressState;

  /// Note resolved from the database. Carries the full [Note] the edit form
  /// needs so the caller (which only had an id) can open it.
  const factory NoteByIdState.completed({required Note note}) =
      NoteById$CompletedState;

  /// Load failed (e.g. the id no longer exists). [error] backs the retry panel.
  const factory NoteByIdState.error({Object? error}) = NoteById$ErrorState;
}

/// Loads a single [Note] by id so a caller holding only an id can open the
/// edit form with the full model.
///
/// Uses [SequentialControllerHandler] because this is a one-shot load: retries
/// queue behind any in-flight load rather than interleaving.
final class NoteByIdController extends StateController<NoteByIdState>
    with SequentialControllerHandler {
  NoteByIdController({
    required this.noteByIdRepository,
    super.initialState = const NoteByIdState.idle(),
  });

  /// Read-only data source for the by-id lookup, injected so tests can swap in
  /// a fake without a database.
  final INoteByIdRepository noteByIdRepository;

  /// Fetches the note with [id], emitting `inProgress` then `completed`/`error`.
  ///
  /// `handle` runs through [SequentialControllerHandler], so a retry triggered
  /// while a load is still running queues behind it instead of racing. Any throw
  /// from the repository (notably a missing id) is routed to the `error`
  /// callback, which surfaces the `error` state the retry panel observes.
  void load(int id) => handle(() async {
    setState(const NoteByIdState.inProgress());
    final note = await noteByIdRepository.noteById(id);
    setState(NoteByIdState.completed(note: note));
  }, error: (error, _) async => setState(NoteByIdState.error(error: error)));
}
