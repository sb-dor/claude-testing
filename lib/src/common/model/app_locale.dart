import 'package:flutter/widgets.dart';

/// The user's language choice. Persisted via [PreferencesService] and applied to
/// `MaterialApp.locale`. Mirrors the shape of [SortOrder].
enum AppLocale {
  /// Follow the device locale (no override).
  system,

  /// Force English.
  en,

  /// Force Russian.
  ru;

  /// Stable key for persistence — never use `index`, which reorders on enum edits.
  String get storageKey => name;

  static AppLocale fromStorageKey(String? key) {
    for (final locale in AppLocale.values) {
      if (locale.name == key) return locale;
    }
    return AppLocale.system;
  }

  /// The [Locale] to hand to `MaterialApp.locale`. `null` means "follow the
  /// device", which is the framework's default resolution behaviour.
  Locale? toLocale() => switch (this) {
    AppLocale.system => null,
    AppLocale.en => const Locale('en'),
    AppLocale.ru => const Locale('ru'),
  };
}
