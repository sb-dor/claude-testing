import 'dart:async';

import 'package:control/control.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../common/model/app_locale.dart';
import '../data/settings_repository.dart';

part 'settings_controller.freezed.dart';

/// Sealed UI state for the settings screen. Exactly one variant is active; the
/// view pattern-matches it. Only [Settings$CompletedState] carries the current
/// values.
@freezed
sealed class SettingsState with _$SettingsState {
  /// Nothing loaded yet.
  const factory SettingsState.idle() = Settings$IdleState;

  /// First read in flight (before the watch stream's first emit).
  const factory SettingsState.inProgress() = Settings$InProgressState;

  /// Latest persisted settings.
  const factory SettingsState.completed({
    required ThemeMode themeMode,
    required AppLocale locale,
  }) = Settings$CompletedState;

  /// Watch failed.
  const factory SettingsState.error({Object? error}) = Settings$ErrorState;
}

/// Watches the persisted settings and applies edits.
///
/// Uses [SequentialControllerHandler] so a re-watch never interleaves with an
/// in-flight one. Writes ([setThemeMode]/[setLocale]) are fire-and-forget local
/// preference updates; the watch stream re-emits the new snapshot, so they need
/// no independent state. The subscription is cancelled in [dispose].
final class SettingsController extends StateController<SettingsState>
    with SequentialControllerHandler {
  SettingsController({
    required this.settingsRepository,
    super.initialState = const SettingsState.idle(),
  });

  final ISettingsRepository settingsRepository;

  /// Live subscription to the repository's settings stream; held so it can be
  /// torn down in [dispose].
  StreamSubscription<SettingsSnapshot>? _subscription;

  /// Starts (or restarts) watching the persisted settings.
  void watch() => handle(() async {
    setState(const SettingsState.inProgress());
    await _subscription?.cancel();
    _subscription = settingsRepository.watch().listen(
      (snapshot) => setState(
        SettingsState.completed(
          themeMode: snapshot.themeMode,
          locale: snapshot.locale,
        ),
      ),
      onError: (Object error, StackTrace _) =>
          setState(SettingsState.error(error: error)),
    );
  }, error: (error, _) async => setState(SettingsState.error(error: error)));

  /// Persists the chosen theme mode; the watch stream reflects the change.
  void setThemeMode(ThemeMode mode) => settingsRepository.setThemeMode(mode);

  /// Persists the chosen language; the watch stream reflects the change.
  void setLocale(AppLocale locale) => settingsRepository.setLocale(locale);

  @override
  void dispose() {
    // The preferences-backed stream is long-lived; cancel it so it stops
    // calling setState after the controller is gone.
    _subscription?.cancel();
    super.dispose();
  }
}
