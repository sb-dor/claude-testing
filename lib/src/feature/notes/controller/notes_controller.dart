import 'dart:async';

import 'package:control/control.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../common/model/sort_order.dart';
import '../data/notes_repository.dart';
import '../models/note.dart';

part 'notes_controller.freezed.dart';

/// Sealed UI state for the notes list, consumed by `StateConsumer` in the view.
///
/// The flow is `idle → inProgress → completed` on success, or any state →
/// `error` on failure. [Notes$CompletedState] is the only variant that carries
/// data ([Note]s); the others are markers the view switches on.
@freezed
sealed class NotesState with _$NotesState {
  /// Nothing loaded yet.
  const factory NotesState.idle() = Notes$IdleState;

  /// First load in flight (before the stream's first emit).
  const factory NotesState.inProgress() = Notes$InProgressState;

  /// Latest list from the database.
  const factory NotesState.completed({required List<Note> notes}) =
      Notes$CompletedState;

  /// Watch failed.
  const factory NotesState.error({Object? error}) = Notes$ErrorState;
}

/// Watches the notes list and re-subscribes when the sort order changes.
///
/// Uses [SequentialControllerHandler] so a re-watch never interleaves with an
/// in-flight one. The list is delivered by a long-lived Drift stream, so the
/// subscription is cancelled in [dispose].
final class NotesController extends StateController<NotesState>
    with SequentialControllerHandler {
  NotesController({
    required this.notesRepository,
    super.initialState = const NotesState.idle(),
  });

  // ── Dependencies ────────────────────────────────────────────────────────────

  /// Read side of the notes domain; provides the long-lived watch stream.
  final INotesRepository notesRepository;

  // ── State ─────────────────────────────────────────────────────────────────--

  /// Live subscription to the current sort order's watch stream. Held so a
  /// re-[watch] (or [dispose]) can cancel the previous one first.
  StreamSubscription<List<Note>>? _subscription;

  // ── Commands ────────────────────────────────────────────────────────────────

  /// (Re)subscribes to the notes list ordered by [sortOrder].
  ///
  /// Emits `inProgress`, cancels any prior subscription, then forwards every
  /// stream emit as `completed` (or `error`). [SequentialControllerHandler]
  /// guarantees a new call never interleaves with an in-flight one. The outer
  /// `error` callback catches failures from setting up the subscription itself;
  /// the inner `onError` catches failures emitted by the stream afterwards.
  void watch({required SortOrder sortOrder}) => handle(() async {
    setState(const NotesState.inProgress());
    // Drop the old stream before re-subscribing so the two orders never
    // double-deliver into the same controller.
    await _subscription?.cancel();
    _subscription = notesRepository
        .watchNotes(sortOrder: sortOrder)
        .listen(
          (notes) => setState(NotesState.completed(notes: notes)),
          onError: (Object error, StackTrace _) =>
              setState(NotesState.error(error: error)),
        );
  }, error: (error, _) async => setState(NotesState.error(error: error)));

  // ── Lifecycle ───────────────────────────────────────────────────────────────

  @override
  void dispose() {
    // The Drift stream is long-lived; cancel it so it does not outlive the
    // controller and leak.
    _subscription?.cancel();
    super.dispose();
  }
}
