import 'dart:async';

import 'package:control/control.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../data/activity_repository.dart';

part 'activity_controller.freezed.dart';

/// Sealed UI state for the activity heatmap. Exactly one variant is active at a
/// time; widgets pattern-match it to choose what to render.
@freezed
sealed class ActivityState with _$ActivityState {
  /// Nothing loaded yet.
  const factory ActivityState.idle() = Activity$IdleState;

  /// First load in flight (before the stream's first emit).
  const factory ActivityState.inProgress() = Activity$InProgressState;

  /// Latest per-day counts from the database, with their summed [total].
  const factory ActivityState.completed({
    required Map<DateTime, int> countsByDay,
    required int total,
  }) = Activity$CompletedState;

  /// Watch failed.
  const factory ActivityState.error({Object? error}) = Activity$ErrorState;
}

/// Watches per-day note-creation counts for the contribution heatmap.
///
/// Uses [SequentialControllerHandler] so a re-watch never interleaves with an
/// in-flight one. Counts are delivered by a long-lived Drift stream, so the
/// subscription is cancelled in [dispose].
final class ActivityController extends StateController<ActivityState>
    with SequentialControllerHandler {
  ActivityController({
    required this.activityRepository,
    super.initialState = const ActivityState.idle(),
  });

  final IActivityRepository activityRepository;

  /// Live subscription to the repository's Drift stream; held so it can be
  /// re-created on each [watch] and torn down in [dispose].
  StreamSubscription<Map<DateTime, int>>? _subscription;

  /// Starts (or restarts) watching per-day counts.
  ///
  /// Emits `inProgress`, then a `completed` state for every stream tick. The
  /// previous subscription is cancelled first so repeated calls never leave two
  /// live listeners pushing into [setState].
  void watch() => handle(() async {
    setState(const ActivityState.inProgress());
    await _subscription?.cancel();
    _subscription = activityRepository.watchDailyCounts().listen(
      (countsByDay) {
        // The subtitle shows a grand total; sum every day's count.
        final total = countsByDay.values.fold(0, (sum, c) => sum + c);
        setState(
          ActivityState.completed(countsByDay: countsByDay, total: total),
        );
      },
      onError: (Object error, StackTrace _) =>
          setState(ActivityState.error(error: error)),
    );
  }, error: (error, _) async => setState(ActivityState.error(error: error)));

  @override
  void dispose() {
    // The Drift stream is long-lived; cancel it so it stops calling setState
    // after the controller is gone.
    _subscription?.cancel();
    super.dispose();
  }
}
