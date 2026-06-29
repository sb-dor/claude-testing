@Tags(['controller'])
library;

import 'dart:async';

import 'package:claude_testing/src/feature/activity/controller/activity_controller.dart';
import 'package:claude_testing/src/feature/activity/data/activity_repository.dart';
import 'package:flutter_test/flutter_test.dart';

/// In-test fake whose stream we drive by hand, so each test controls exactly
/// when (and what) the controller receives.
class _FakeActivityRepository implements IActivityRepository {
  final _controller = StreamController<Map<DateTime, int>>();

  void emit(Map<DateTime, int> counts) => _controller.add(counts);
  void emitError(Object error) => _controller.addError(error);

  @override
  Stream<Map<DateTime, int>> watchDailyCounts() => _controller.stream;
}

void main() {
  group('ActivityController', () {
    late _FakeActivityRepository repo;
    late ActivityController controller;

    setUp(() {
      repo = _FakeActivityRepository();
      controller = ActivityController(activityRepository: repo);
    });

    tearDown(() => controller.dispose());

    test('starts idle', () {
      expect(controller.state, isA<Activity$IdleState>());
    });

    test('idle -> inProgress -> completed with summed total on emit', () async {
      controller.watch();
      // handle() runs the body asynchronously; let it set inProgress + subscribe.
      await Future<void>.delayed(const Duration(milliseconds: 10));
      expect(controller.state, isA<Activity$InProgressState>());

      repo.emit({DateTime(2026, 6, 1): 2, DateTime(2026, 6, 2): 3});
      await Future<void>.delayed(const Duration(milliseconds: 10));

      final state = controller.state;
      expect(state, isA<Activity$CompletedState>());
      state as Activity$CompletedState;
      expect(state.total, 5); // 2 + 3 across both days
      expect(state.countsByDay, hasLength(2));
    });

    test('re-emits a new completed state on every stream tick', () async {
      controller.watch();
      await Future<void>.delayed(const Duration(milliseconds: 10));

      repo.emit({DateTime(2026, 6, 1): 1});
      await Future<void>.delayed(const Duration(milliseconds: 10));
      expect((controller.state as Activity$CompletedState).total, 1);

      repo.emit({DateTime(2026, 6, 1): 4, DateTime(2026, 6, 3): 2});
      await Future<void>.delayed(const Duration(milliseconds: 10));
      expect((controller.state as Activity$CompletedState).total, 6);
    });

    test('stream error transitions to error state', () async {
      controller.watch();
      await Future<void>.delayed(const Duration(milliseconds: 10));

      repo.emitError(Exception('boom'));
      await Future<void>.delayed(const Duration(milliseconds: 10));

      expect(controller.state, isA<Activity$ErrorState>());
    });
  });
}
