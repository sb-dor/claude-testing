# Settings feature — design

**Date:** 2026-06-29
**Status:** Approved (pending spec review)
**App:** DevNotes (`claude_testing`, Flutter)

## Overview

Add a **Settings** screen exposing two app-level preferences:

1. **Theme mode** — System / Light / Dark (persistence + `MaterialApp` wiring already exist).
2. **App language** — System / English / Russian (new preference; the app currently follows the
   device locale with no override).

Both apply **live** across the whole app: `main.dart`'s root `MaterialApp` is already wrapped in a
`ListenableBuilder` on `PreferencesService`, so changing a preference rebuilds the app immediately.

The feature follows the project's full feature architecture (`AI_INSTRUCTIONS.md`): a config widget
owning the controller lifecycle, a `StateController` with a Freezed sealed state, and an
`abstract interface` repository — wrapping the existing shared `PreferencesService`.

## Goals

- A reachable Settings screen (gear icon in the notes app bar).
- Change theme mode and have the app re-theme instantly.
- Change app language and have the whole app re-localize instantly.
- Conform to the established feature layout, layer rules, and localization rules.
- Test/preview/doc parity with the existing features.

## Non-goals (out of scope)

- Heatmap accent-color picker (deferred; persistence already exists if revisited later).
- Default sort-order control in settings (the notes screen already has a sort menu).
- Any new persisted entity / Drift table (settings live in `SharedPreferences`).
- Desktop module/`DesktopController` navigation infra (does not exist in this app yet).

## Architecture

### Layer direction (unchanged project rule)

```
widgets → controller → data (ISettingsRepository) → PreferencesService (shared service)
```

Widgets never touch `PreferencesService` directly; all reads/writes route through the controller,
which calls the repository. (The root `MaterialApp` continues to read `preferences` directly for the
live theme/locale rebuild — that is app bootstrap, not feature-widget code.)

### Shared plumbing (`lib/src/common/`)

**`model/app_locale.dart`** — new enum mirroring `sort_order.dart`:

```dart
enum AppLocale {
  system,
  en,
  ru;

  String get storageKey => name;
  static AppLocale fromStorageKey(String? key) =>
      AppLocale.values.firstWhere((l) => l.name == key, orElse: () => AppLocale.system);

  /// `null` means "follow the device locale" (passed straight to MaterialApp.locale).
  Locale? toLocale() => switch (this) {
        AppLocale.system => null,
        AppLocale.en => const Locale('en'),
        AppLocale.ru => const Locale('ru'),
      };
}
```

**`preferences/preferences_service.dart`** — add, alongside the existing theme/sort/accent members:

```dart
static const _kLocale = 'pref.locale';

AppLocale get appLocale => AppLocale.fromStorageKey(_prefs.getString(_kLocale));

Future<void> setAppLocale(AppLocale locale) async {
  if (locale == appLocale) return;
  await _prefs.setString(_kLocale, locale.storageKey);
  notifyListeners();
}
```

**`main.dart`** — add one line to the `MaterialApp`:

```dart
locale: dependencies.preferences.appLocale.toLocale(),
```

(`null` ⇒ device locale, preserving current behavior until the user overrides it.)

### Feature `lib/src/feature/settings/`

```
settings/
├── controller/
│   ├── settings_controller.dart
│   └── settings_controller.freezed.dart      # generated
├── data/
│   └── settings_repository.dart
└── widgets/
    ├── desktop/
    │   └── settings_desktop_widget.dart
    ├── mobile/
    │   └── settings_mobile_widget.dart
    └── settings_config_widget.dart
```

No `models/` folder: there is no owned domain entity, only two preference values. The completed
state carries them directly.

**`data/settings_repository.dart`**

```dart
typedef SettingsSnapshot = ({ThemeMode themeMode, AppLocale locale});

abstract interface class ISettingsRepository {
  /// Emits the current settings immediately, then again on every change.
  Stream<SettingsSnapshot> watch();
  Future<void> setThemeMode(ThemeMode mode);
  Future<void> setLocale(AppLocale locale);
}

final class SettingsRepositoryImpl implements ISettingsRepository { ... }
```

- `SettingsRepositoryImpl({required PreferencesService preferences})`.
- `watch()` bridges the `ChangeNotifier` to a stream. **Must close** per the stream rule: build a
  `StreamController`, on `onListen` add the current snapshot and attach a `preferences` listener that
  re-adds on change; on `onCancel` remove the listener and `close()`. Guard against adding after
  close.
- `setThemeMode` / `setLocale` delegate to `preferences.setThemeMode` / `setAppLocale`. The notify
  triggers the `watch()` stream to re-emit, so the controller updates without a separate write-state.

**`controller/settings_controller.dart`**

```dart
@freezed
sealed class SettingsState with _$SettingsState {
  const factory SettingsState.initial() = Settings$InitialState;
  const factory SettingsState.inProgress() = Settings$InProgressState;
  const factory SettingsState.completed({
    required ThemeMode themeMode,
    required AppLocale locale,
  }) = Settings$CompletedState;
  const factory SettingsState.error({Object? error}) = Settings$ErrorState;
}

class SettingsController extends StateController<SettingsState>
    with SequentialControllerHandler {
  SettingsController({required this.settingsRepository,
      super.initialState = const SettingsState.initial()});

  final ISettingsRepository settingsRepository;
  StreamSubscription<SettingsSnapshot>? _sub;

  void watch() => handle(() async {
    setState(const SettingsState.inProgress());
    await _sub?.cancel();
    _sub = settingsRepository.watch().listen(
      (s) => setState(SettingsState.completed(themeMode: s.themeMode, locale: s.locale)),
      onError: (Object e) => setState(SettingsState.error(error: e)),
    );
  }, error: (e, _) async => setState(SettingsState.error(error: e)));

  void setThemeMode(ThemeMode mode) => settingsRepository.setThemeMode(mode);
  void setLocale(AppLocale locale) => settingsRepository.setLocale(locale);

  @override
  void dispose() { _sub?.cancel(); super.dispose(); }
}
```

- `SequentialControllerHandler` (load/watch). Setters are fire-and-forget local writes; the watch
  stream reflects the result, so they need no independent state machine.

**`widgets/settings_config_widget.dart`**

- `StatefulWidget`; `initState` creates `SettingsController(SettingsRepositoryImpl(preferences:
  Dependencies.of(context).preferences))` and calls `watch()`; `dispose` disposes the controller.
- Exposes `SettingsScope extends InheritedWidget` (holds the state object), `SettingsScope.of(context)`.
- Static `open(BuildContext context)` ⇒ `Navigator.push(context, MaterialPageRoute(builder: ...))`
  (mobile-style nav; no desktop module infra here).
- `build` selects layout via
  `context.screenSizeMaybeWhen(orElse: () => const SettingsMobileWidget(), desktop: () => const SettingsDesktopWidget())`.

**`widgets/mobile/` + `widgets/desktop/`**

- `Scaffold` + `AppBar(title: settingsTitle)`.
- Body reads the scoped controller's state:
  - `Settings$InProgressState`/`initial` ⇒ `LoadingWidget`.
  - `Settings$ErrorState` ⇒ `ErrorStateWidget` with retry ⇒ `controller.watch()`.
  - `Settings$CompletedState` ⇒ two sections:
    - **Theme** (`themeLabel`): System/Light/Dark, current = `state.themeMode`, tap ⇒
      `controller.setThemeMode(...)`.
    - **Language** (`languageLabel`): System/English/Russian, current = `state.locale`, tap ⇒
      `controller.setLocale(...)`.
  - Use `StateConsumer`/`ListenableBuilder` on the controller (consistent with sibling features).
- Desktop differs only by width-constraining the content column; otherwise shares the section rows.

### Entry point

Add a settings gear `IconButton` to the notes screen app bar in
`lib/src/feature/notes/widgets/mobile/notes_mobile_widget.dart` and `.../desktop/notes_desktop_widget.dart`,
calling `SettingsConfigWidget.open(context)`. This is the only edit to an existing feature.

## Data flow

1. Boot ⇒ notes screen. Tap gear ⇒ push `SettingsConfigWidget` ⇒ `initState` ⇒ `watch()` ⇒
   `InProgress` ⇒ `Completed(themeMode, locale)`.
2. Pick **Dark** ⇒ `controller.setThemeMode(dark)` ⇒ `repo.setThemeMode` ⇒
   `preferences.setThemeMode` ⇒ `notifyListeners` ⇒ **(a)** root `MaterialApp` rebuilds → app
   re-themes; **(b)** `repo.watch()` re-emits → `Completed` updates → settings UI shows the new
   selection.
3. Pick **Russian** ⇒ `controller.setLocale(ru)` ⇒ `preferences.setAppLocale(ru)` ⇒ `notifyListeners`
   ⇒ root `MaterialApp.locale` flips to `Locale('ru')` → entire app re-localizes live, including the
   open settings screen.

## Error handling

- `watch()` stream error ⇒ `Settings$ErrorState` ⇒ `ErrorStateWidget` + retry button calling
  `controller.watch()`.
- Preference writes are local and fast; failures (unlikely) surface through the next `watch()` emit.
- The `watch()` stream is closed on `onCancel`/controller `dispose` (no leak), per the repository
  stream rule.

## Localization

Reuse existing keys: `themeLabel`, `themeSystem`, `themeLight`, `themeDark`.

Add to **both** `intl_en.arb` and `intl_ru.arb`:

| Key | en | ru |
|---|---|---|
| `settingsTitle` | Settings | Настройки |
| `languageLabel` | Language | Язык |
| `languageSystem` | System | Системный |
| `languageEnglish` | English | Английский |
| `languageRussian` | Russian | Русский |

Run intl generation as part of codegen; never edit generated localization.

## Codegen

`@freezed` on `SettingsState` ⇒ run:

```bash
dart run build_runner build --delete-conflicting-outputs && dart format lib/
```

## Testing & parity

Mirror the conventions used by the other features:

- **Controller test** (`controller` tag): fake `ISettingsRepository` driving a `StreamController`;
  assert `initial → inProgress → completed`, error transition, and that `setThemeMode`/`setLocale`
  forward to the repo and the re-emit updates state.
- **Data test** (`data` tag): real `SettingsRepositoryImpl` over a `PreferencesService` built from
  `SharedPreferences.setMockInitialValues({})`; `watch()` emits the current snapshot, setters persist
  and trigger a re-emit; stream closes on cancel.
- **Widget test** (`widget` tag): pump `SettingsConfigWidget` via the shared `pumpScreen` harness;
  assert sections render, tap Dark / Russian, assert the controller/preference updated.
- **Integration test** (`integration_test/settings_test.dart`): boot the app via `bootApp`, open
  settings from the notes gear, switch theme, assert the app reflects it; pin locale to English first
  for stable assertions (the host device defaults to Russian).
- **Preview** (`settings_previews.dart`) and **doc comments** to match the other features.

## Open questions

None — scope, architecture, and folder layout are settled.
