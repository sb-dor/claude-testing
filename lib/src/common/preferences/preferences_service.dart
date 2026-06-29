import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../model/app_locale.dart';
import '../model/sort_order.dart';

/// Thin reactive wrapper over [SharedPreferences] for app-level UI preferences.
///
/// It is a [ChangeNotifier] so widgets can observe it with `ListenableBuilder`
/// (e.g. the root [MaterialApp] rebuilding on theme change). This is a shared
/// service injected through [Dependencies]; it is not a feature controller.
class PreferencesService with ChangeNotifier {
  PreferencesService(this._prefs);

  final SharedPreferences _prefs;

  static const _kThemeMode = 'pref.themeMode';
  static const _kSortOrder = 'pref.sortOrder';
  static const _kHeatmapAccent = 'pref.heatmapAccent';
  static const _kLocale = 'pref.locale';

  /// Loads preferences from disk. Call once during app bootstrap.
  static Future<PreferencesService> create() async =>
      PreferencesService(await SharedPreferences.getInstance());

  ThemeMode get themeMode =>
      ThemeMode.values[_prefs.getInt(_kThemeMode) ?? ThemeMode.system.index];

  Future<void> setThemeMode(ThemeMode mode) async {
    if (mode == themeMode) return;
    await _prefs.setInt(_kThemeMode, mode.index);
    notifyListeners();
  }

  SortOrder get sortOrder =>
      SortOrder.fromStorageKey(_prefs.getString(_kSortOrder));

  Future<void> setSortOrder(SortOrder order) async {
    if (order == sortOrder) return;
    await _prefs.setString(_kSortOrder, order.storageKey);
    notifyListeners();
  }

  /// ARGB value used as the heatmap's "full intensity" colour.
  int get heatmapAccent =>
      _prefs.getInt(_kHeatmapAccent) ?? const Color(0xFF39D353).toARGB32();

  Future<void> setHeatmapAccent(int argb) async {
    if (argb == heatmapAccent) return;
    await _prefs.setInt(_kHeatmapAccent, argb);
    notifyListeners();
  }

  /// The language override applied to `MaterialApp.locale`. Defaults to
  /// [AppLocale.system] (follow the device).
  AppLocale get appLocale =>
      AppLocale.fromStorageKey(_prefs.getString(_kLocale));

  Future<void> setAppLocale(AppLocale locale) async {
    if (locale == appLocale) return;
    await _prefs.setString(_kLocale, locale.storageKey);
    notifyListeners();
  }
}
