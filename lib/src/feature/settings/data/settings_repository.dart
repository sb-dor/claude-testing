import 'dart:async';

import 'package:flutter/material.dart';

import '../../../common/model/app_locale.dart';
import '../../../common/preferences/preferences_service.dart';

/// Immutable snapshot of the two settings the screen edits. A Dart record
/// avoids a one-off model class for what is just a pair of preference values.
typedef SettingsSnapshot = ({ThemeMode themeMode, AppLocale locale});

/// Read/write side of the settings domain, backed by the shared
/// [PreferencesService]. The controller talks to this interface; widgets never
/// touch [PreferencesService] directly.
abstract interface class ISettingsRepository {
  /// Emits the current settings immediately, then again on every change. The
  /// stream is closed when the listener cancels.
  Stream<SettingsSnapshot> watch();

  Future<void> setThemeMode(ThemeMode mode);

  Future<void> setLocale(AppLocale locale);
}

final class SettingsRepositoryImpl implements ISettingsRepository {
  SettingsRepositoryImpl({required this.preferences});

  final PreferencesService preferences;

  SettingsSnapshot get _snapshot =>
      (themeMode: preferences.themeMode, locale: preferences.appLocale);

  @override
  Stream<SettingsSnapshot> watch() {
    // Bridge the [PreferencesService] ChangeNotifier to a stream. Resources are
    // attached on first listen and released (listener removed + stream closed)
    // on cancel, so the stream always has a close path (see AI_INSTRUCTIONS.md).
    final controller = StreamController<SettingsSnapshot>();
    void emit() {
      if (!controller.isClosed) controller.add(_snapshot);
    }

    controller
      ..onListen = () {
        emit(); // push the current values up front
        preferences.addListener(emit); // then forward every change
      }
      ..onCancel = () {
        preferences.removeListener(emit);
        if (!controller.isClosed) controller.close();
      };
    return controller.stream;
  }

  @override
  Future<void> setThemeMode(ThemeMode mode) => preferences.setThemeMode(mode);

  @override
  Future<void> setLocale(AppLocale locale) => preferences.setAppLocale(locale);
}
