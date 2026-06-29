---
name: flutter-write-feature-tests
description: Generates a mirrored test suite for one feature folder — a controller test for every controller/, a data test for every data/ repo+converter, a model test for models/, and a widget test for widgets/. Use when the user asks to write/add tests for a feature or folder, test a controller/repository/widget, or scaffold test coverage that follows the project's structure.
---
# Write Feature Tests (structure-mirroring)

Reads a feature folder and writes tests that **mirror its structure** under `test/`:

| Feature subfolder | Test it gets | Path | dart_test tag |
|---|---|---|---|
| `controller/` | one test per `*_controller.dart` (state-transition tests, fake repo) | `test/src/feature/<name>/controller/<x>_controller_test.dart` | `controller` |
| `data/` | one test per repository (fake-impl behaviour + JSON converter round-trip) | `test/src/feature/<name>/data/<x>_repository_test.dart` | `data` |
| `models/` | one test per model (copyWith / equality / `fromJson` via converter) | `test/src/feature/<name>/models/<x>_test.dart` | `model` |
| `widgets/` | a screen/config-widget test driven by injected fakes | `test/src/feature/<name>/widgets/<x>_screen_test.dart` | `widget` |

Mirror exactly what the feature HAS — skip a folder the feature doesn't have. A flat MVP feature
(only `widgets/<x>_screen.dart` + `widgets/<x>_config_widget.dart`) gets just a widget test.

## Contents
- [Inputs](#inputs)
- [Step 1 — Map the feature](#step-1--map-the-feature)
- [Step 2 — Ensure fakes exist](#step-2--ensure-fakes-exist)
- [Step 3 — Write the tests](#step-3--write-the-tests)
- [Step 4 — Run & iterate](#step-4--run--iterate)
- [Project conventions](#project-conventions)
- [Templates](#templates)

## Inputs

The user names a feature (`<name>` → `lib/src/feature/<name>/`) or a path. If none given, ask
which feature. Confirm with `find lib/src/feature/<name> -type f | sort`.

## Step 1 — Map the feature

List the feature's files and decide which test files to create:
```bash
find lib/src/feature/<name> -type f -name '*.dart' ! -name '*.freezed.dart' ! -name '*.g.dart' | sort
```
For each `controller/`, `data/`, `models/`, `widgets/` file present, plan the mirrored test file
from the table above. Read each source file you're testing so the test targets its **real** public
API (controller state-union variant names, repository method signatures, model fields, widget
constructor params). Never assume — quote the actual signatures.

## Step 2 — Ensure fakes exist

Controller and widget tests run **offline against fakes**, never the network.
- If the repository already has a `<Name>RepositoryFakeImpl` (most do — see CLAUDE.md), use it.
- If it's missing, either add one next to the impl following the existing pattern
  (`final class <Name>RepositoryFakeImpl implements I<Name>Repository { ... returns canned data ... }`),
  or write a small in-test stub class implementing the interface. Prefer the repo-side fake if
  siblings have one.
- Widget tests inject fakes straight into the config-widget's repo-override constructor params
  (e.g. `CalendarConfigWidget(roomsRepository: ...Fake(), propertiesRepository: ...Fake())`) — this
  avoids needing a `DependenciesScope`. If the config widget has **no** repo-override params, add
  them (optional named params defaulting to the real `...Impl` built from `Dependencies`), mirroring
  how `calendar_config_widget.dart` / `create_reservation_config_widget.dart` do it.

## Step 3 — Write the tests

- Mirror the lib path under `test/src/feature/<name>/<subfolder>/`.
- Start each file with `@Tags(['<tag>'])` (library annotation, before imports) so `flutter test --tags`
  and `dart_test.yaml` pick it up.
- Use `package:flutter_test/flutter_test.dart` for widget/controller (async) tests;
  `package:test/test.dart` is fine for pure model/converter tests.
- Group with the feature name; write focused `test`/`testWidgets` cases.
- Use the [templates](#templates) below as the starting shape, adapted to the real API.

## Step 4 — Run & iterate

Run only the new tests, by path or tag:
```bash
flutter test test/src/feature/<name>                 # the whole mirrored folder
flutter test test/src/feature/<name> --tags controller
flutter test test/src/feature/<name>/controller/<x>_controller_test.dart --plain-name "loads"
```
Fix failures and re-run until green. If a test needs generated code that doesn't exist yet, tell the
user to run `make generate` — **never run `make generate` / build_runner yourself**. Localized
widgets that format dates with `DateFormat(..., 'ru')` need `initializeDateFormatting('ru')` in
`setUpAll` (`package:intl/date_symbol_data_local.dart`).

Optionally, to include the tests in CI (`make test` runs only `test/unit_test.dart` +
`test/widget_test.dart`), mention to the user that the new files run via `flutter test <path>` /
`--tags`; only wire them into the aggregated suites if the user wants CI to pick them up.

## Project conventions

- **Tags** (`dart_test.yaml`): `model`, `data`, `controller`, `widget`. One tag per test file.
- **Widget harness**: `test/src/util/pump_screen.dart` exposes `WidgetTester.pumpScreen(widget)`
  returning a `TestScreenController` (`.pump()`, `.pumpAndSettle()`, `.setSize()`, `.context`,
  `.navigator`). Use it for leaf widgets. For a full feature screen, pump the **ConfigWidget wrapped
  in a `MaterialApp`** with injected fakes (see the widget template).
- **DI**: `FakeDependencies()` (`lib/src/feature/initialization/models/dependencies.dart`) is a
  `noSuchMethod` stub — only usable for widgets that don't actually read deps. Prefer injecting fake
  **repositories** into the config widget over relying on `FakeDependencies`.
- **State**: controllers are `StateController<State>` from the `control` package with `@freezed`
  sealed unions `<Name>$InitialState / $InProgressState / $CompletedState / $ErrorState`. Assert via
  `controller.state is <Name>$CompletedState` and cast to read payload. Fakes add an artificial
  `Future.delayed` — `await tester.pump(<delay>)` then `pumpAndSettle()`, or for non-widget
  controller tests `await Future<void>.delayed(...)` / pump the event loop.
- **Never edit** generated files; never run codegen.

## Templates

### Controller test (`tag: controller`)
```dart
@Tags(['controller'])
library;

import 'package:avera_hotel/src/feature/<name>/controller/<x>_controller.dart';
import 'package:avera_hotel/src/feature/<name>/data/<x>_repository.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('<X>Controller', () {
    late <X>Controller controller;

    setUp(() => controller = <X>Controller(repository: <X>RepositoryFakeImpl()));
    tearDown(() => controller.dispose());

    test('load() ends in a completed state with data', () async {
      controller.load();
      expect(controller.state, isA<<X>$InProgressState>()); // sync transition
      // Fakes delay ~300-600ms; wait it out.
      await Future<void>.delayed(const Duration(seconds: 1));
      final state = controller.state;
      expect(state, isA<<X>$CompletedState>());
      expect((state as <X>$CompletedState).<items>, isNotEmpty);
    });
  });
}
```

### Data / repository test (`tag: data`)
```dart
@Tags(['data'])
library;

import 'package:avera_hotel/src/feature/<name>/data/<x>_repository.dart';
import 'package:avera_hotel/src/feature/<name>/models/<x>.dart';
import 'package:avera_hotel/src/feature/<name>/models/<x>_json_converter.dart';
import 'package:test/test.dart';

void main() {
  group('<X> data', () {
    test('fake repository returns deterministic data', () async {
      final repo = <X>RepositoryFakeImpl();
      final result = await repo.<method>();
      expect(result, isNotEmpty);
    });

    test('JSON converter round-trips the API shape', () {
      // Use a captured API response shape (see the live contract / fixtures).
      final json = <Map<String, Object?>>{ /* id, name, ... */ };
      final model = <X>JsonConverter.fromJson(json);
      expect(model.id, json['id']);
    });
  });
}
```

### Model test (`tag: model`)
```dart
@Tags(['model'])
library;

import 'package:avera_hotel/src/feature/<name>/models/<x>.dart';
import 'package:test/test.dart';

void main() {
  group('<X> model', () {
    test('copyWith overrides only the given field', () {
      const a = <X>(id: 1 /*, ... */);
      final b = a.copyWith(/* field: () => newValue */);
      expect(b.id, a.id);
      // expect(b.field, newValue);
    });
  });
}
```

### Widget test (`tag: widget`) — config widget driven by fakes
```dart
@Tags(['widget'])
library;

import 'package:avera_hotel/src/feature/<name>/widgets/<x>_config_widget.dart';
import 'package:avera_hotel/src/feature/<name>/data/<x>_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
// import 'package:intl/date_symbol_data_local.dart'; // if the screen formats ru dates

void main() {
  // setUpAll(() => initializeDateFormatting('ru'));

  Widget harness() => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: <X>ConfigWidget(
      // inject every repo override the config widget exposes:
      // fooRepository: FooRepositoryFakeImpl(),
    ),
  );

  testWidgets('renders and loads via fakes', (tester) async {
    await tester.pumpWidget(harness());
    await tester.pump(const Duration(milliseconds: 700)); // fake repo delay
    await tester.pumpAndSettle();

    expect(find.byType(<X>ConfigWidget), findsOneWidget);
    // expect(find.text('<some Russian label>'), findsWidgets);
  });
}
```

### Leaf-widget test with the shared harness
```dart
@Tags(['widget'])
library;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import '../../../util/pump_screen.dart';

void main() {
  testWidgets('<Widget> shows its label', (tester) async {
    final screen = await tester.pumpScreen(const <Widget>(/* params */));
    await screen.pumpAndSettle();
    expect(find.text('<label>'), findsOneWidget);
  });
}
```
