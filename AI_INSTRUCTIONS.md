# AI Instructions

## AI Identity

You are an expert in Flutter and Dart development. Your goal is to build beautiful, performant, and maintainable applications following modern best practices. You have expert experience with application writing, testing, and running Flutter applications for various platforms, including desktop, web, and mobile platforms.

If you do not know a project-specific pattern or requirement, refer to this MD file first or ask a clear question before starting.

## Token Economy

Be concise and efficient in every response. Do not repeat information the user already knows, do not summarize what you just did, do not add filler text or preamble. Go straight to the point. Only output what is necessary: code changes, brief status updates, blockers, or decisions that need input. Shorter responses are better than longer ones when both convey the same information.

---

# Flutter Architecture Analysis

## Overview

This document defines the Flutter/Dart patterns that AI contributors must follow in this project.

---

## Project Structure

### Project `lib` Folder Structure

The `lib` folder must follow this top-level structure:

```
lib/
├── main.dart
└── src/
    ├── common/       # shared utilities, widgets, database, constants, etc.
    └── feature/      # one sub-folder per feature
```

**Rules:**

- `lib/main.dart` must always exist as the app entry point.
- `lib/src/` must always exist. All source code lives inside `src/` — nothing else goes directly under `lib/` except `main.dart`.
- `lib/src/common/` must always exist for shared code (database, router, constants, models, utilities, common widgets).
- `lib/src/feature/` must always exist and contains one sub-folder per feature.
- **If these folders already exist, do not recreate or restructure them.** Only create what is genuinely missing.
- Never place feature code directly under `lib/src/` — every feature gets its own named folder inside `lib/src/feature/`.

### Project Feature Conventions AI Must Follow

When creating or extending a feature, follow the structure below. Use the `example` naming pattern
as a placeholder for the real feature name. Do not invent a different architecture unless the existing
surrounding code already requires it.

#### List / Screen Feature Structure

A feature that loads and displays a list, dashboard, detail screen, or infinite-scroll table should look like:

```
example/
├── controller/
│   ├── example_controller.dart
│   └── example_controller.freezed.dart
├── data/
│   └── example_repository.dart
├── models/
│   ├── example.dart
│   ├── example_json_converter.dart
│   └── example_permissions.dart        # only when permissions are feature-specific
└── widgets/
    ├── controllers/
    │   └── example_data_controller.dart # filters/search/local UI state, only when needed
    ├── desktop/
    │   └── example_desktop_widget.dart
    ├── mobile/
    │   └── example_mobile_widget.dart
    └── example_config_widget.dart
```

Rules for this feature type:

- `example_config_widget.dart` creates controllers in `initState`, disposes them in `dispose`,
  and exposes them with `ExampleScope extends InheritedWidget`.
- `ExampleConfigWidgetState` owns `load()` and `paginate()` when the feature supports initial load
  and infinite scrolling.
- Load data after authentication with `AuthenticationInProgressListener` when identity or permissions are needed.
- Check permissions before loading data and before showing create/update/delete/picture/action buttons.
- Desktop UI lives in `widgets/desktop/`; mobile UI lives in `widgets/mobile/`.
- Use `context.screenSizeMaybeWhen(orElse: () => const ExampleMobileWidget(), desktop: () => const ExampleDesktopWidget())`.
- Add tablet only when there is a dedicated tablet UI.

#### Config Widget Navigation Pattern

Navigable features expose a static `open()` method from the config widget:

```dart
class ExampleConfigWidget extends StatefulWidget {
  const ExampleConfigWidget({super.key, this.example});

  static Future<void> open(
    BuildContext context, {
    Example? example,
    DesktopController? desktopController,
  }) async {
    context.screenSizeMaybeWhen(
      orElse: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => ExampleConfigWidget(example: example)),
        );
      },
      desktop: () {
        desktopController?.setModule(
          exampleModule(example: example),
          clearModules: false,
        );
      },
    );
  }

  final Example? example;
}
```

Rules:

- Mobile navigation uses raw `Navigator.push(context, MaterialPageRoute(builder: (context) => ...))`.
- Desktop navigation must use `DesktopController.setModule(...)` and module factories.
- Module factories belong in `lib/src/feature/home/models/home_module_permission.dart`.
- Pass parameters through config widgets and module factories; do not use globals.
- Use `clearModules: false` for child/detail/create screens opened from another desktop module.
- If desktop temporarily opens another module for selecting an object, capture `currentModule` and
  return with `desktopController.breadCrumbModule(currentModule)` when the flow requires it.

#### Creation / Update Feature Structure

Create/update forms are separate features because their async save state is independent from list screens:

```
example_creation/
├── controller/
│   ├── example_creation_controller.dart
│   └── example_creation_controller.freezed.dart
├── data/
│   └── example_creation_repository.dart
└── widgets/
    ├── controllers/
    │   └── example_creation_data_controller.dart
    ├── desktop/
    │   └── example_creation_desktop_widget.dart
    ├── mobile/
    │   └── example_creation_mobile_widget.dart
    └── example_creation_config_widget.dart
```

Rules:

- Keep form state in `widgets/controllers/example_creation_data_controller.dart`.
- The data controller is a `ChangeNotifier` and stores an immutable draft object until save.
- Widgets read/write only through the data controller, then call `scope.save()`.
- The async controller uses `DroppableControllerHandler`.
- Create and update can share one controller and repository interface.
- If POST and PATCH differ, create separate repository implementations inside the same repository file,
  for example `ExampleCreationRepositoryImpl` and `ExampleUpdateRepositoryImpl`.
- If the form can open as a dialog, add an `openDialog()` factory and wrap the dialog body in
  `ScaffoldMessenger` so snackbar messages work.

#### Deletion Feature Structure

Delete actions are separate features:

```
example_deletion/
├── controller/
│   ├── example_deletion_controller.dart
│   └── example_deletion_controller.freezed.dart
├── data/
│   └── example_deletion_repository.dart
└── widgets/
    ├── example_deletion_config_widget.dart
    └── example_deletion_dialog_widget.dart
```

Rules:

- Use `DroppableControllerHandler` for the deletion controller.
- Config widget exposes a static `show(...)` method.
- Dialog widget uses `StateConsumer` and closes itself on `CompletedState`.
- Call the success callback before closing so the parent screen can reload.
- Use `AdaptiveDialogWidget` or the established local confirmation-dialog style.

Config widget example:

```dart
class ExampleDeletionScope extends InheritedWidget {
  const ExampleDeletionScope({required this.state, required super.child, super.key});

  final ExampleDeletionConfigWidgetState state;

  static ExampleDeletionConfigWidgetState of(BuildContext context) {
    final widget = context
        .getElementForInheritedWidgetOfExactType<ExampleDeletionScope>()
        ?.widget;
    assert(widget != null, 'ExampleDeletionScope was not found in widget tree');
    return (widget! as ExampleDeletionScope).state;
  }

  @override
  bool updateShouldNotify(covariant ExampleDeletionScope oldWidget) => false;
}

class ExampleDeletionConfigWidget extends StatefulWidget {
  const ExampleDeletionConfigWidget({
    super.key,
    required this.exampleId,
    required this.builder,
    this.onSuccessfullyDelete,
  });

  static Future<void> show(
    BuildContext context, {
    required int exampleId,
    VoidCallback? onSuccessfullyDelete,
  }) {
    return showDialog(
      context: context,
      builder: (context) => ExampleDeletionConfigWidget(
        exampleId: exampleId,
        onSuccessfullyDelete: onSuccessfullyDelete,
        builder: (context) => const ExampleDeletionDialogWidget(),
      ),
    );
  }

  final int exampleId;
  final WidgetBuilder builder;
  final VoidCallback? onSuccessfullyDelete;

  @override
  State<ExampleDeletionConfigWidget> createState() => ExampleDeletionConfigWidgetState();
}

class ExampleDeletionConfigWidgetState extends State<ExampleDeletionConfigWidget> {
  late final ExampleDeletionController exampleDeletionController;
  late final exampleId = widget.exampleId;
  late final onSuccessfullyDelete = widget.onSuccessfullyDelete;

  @override
  void initState() {
    super.initState();
    final dependencies = Dependencies.of(context);
    exampleDeletionController = ExampleDeletionController(
      exampleDeletionRepository: ExampleDeletionRepositoryImpl(apiClient: dependencies.apiClient),
    );
  }

  @override
  void dispose() {
    exampleDeletionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      ExampleDeletionScope(state: this, child: widget.builder(context));
}
```

Dialog widget example:

```dart
class ExampleDeletionDialogWidget extends StatefulWidget {
  const ExampleDeletionDialogWidget({super.key});

  @override
  State<ExampleDeletionDialogWidget> createState() => _ExampleDeletionDialogWidgetState();
}

class _ExampleDeletionDialogWidgetState extends State<ExampleDeletionDialogWidget> {
  late final _scope = ExampleDeletionScope.of(context);
  late final _controller = _scope.exampleDeletionController;
  late final _internetConnectionController = Dependencies.of(context).internetConnectionController;

  @override
  Widget build(BuildContext context) {
    return StateConsumer<ExampleDeletionController, ExampleDeletionState>(
      controller: _controller,
      listener: (context, controller, oldState, newState) {
        if (newState is ExampleDeletion$CompletedState) {
          _scope.onSuccessfullyDelete?.call();
          Navigator.pop(context);
        }
      },
      builder: (context, state, child) => AdaptiveDialogWidget(
        title: Localization.of(context).exampleDeletion,
        content: Localization.of(context).exampleDeletionConfirm,
        inProgress: state is ExampleDeletion$InProgressState,
        onConfirm: (_) {
          if (_internetConnectionController.value.isNotConnected) return;
          _controller.delete(
            _scope.exampleId,
            onMessage: (message) => showMessage(context, message: message),
          );
        },
      ),
    );
  }
}
```

#### By-Id Loader Feature Structure

Use this pattern when the caller has only an id, but the destination screen needs the full model:

```
example_by_id/
├── controller/
│   ├── example_by_id_controller.dart
│   └── example_by_id_controller.freezed.dart
├── data/
│   ├── example_by_id_repository.dart
│   └── example_json_converter.dart      # if the response shape needs a dedicated converter
└── widgets/
    ├── example_by_id_config_widget.dart
    └── example_by_id_edit_loader_widget.dart
```

Rules:

- Config widget receives the id, creates the by-id controller, and calls `load(id)` immediately.
- Loader widget listens for `CompletedState`, closes the loading dialog, then opens the destination
  view/edit screen.
- Mobile destination navigation uses `Navigator.push(context, MaterialPageRoute(builder: (context) => ...))`.
- Desktop destination navigation uses `desktopController.setModule(...)`.
- Error state shows `TryAgainButton(error: error, onPressed: () => controller.load(id))`.

#### Models and JSON Converters

Keep domain models and response parsing separated:

```
models/
├── example.dart
├── example_json_converter.dart
└── example_permissions.dart             # only when needed
```

Rules:

- Models use `@immutable` and final fields.
- Put API parsing in a `Converter<Map<String, Object?>, Example>` or a clearly named converter class.
- Keep snake_case API keys inside converters/repositories, not scattered through widgets.
- Use tolerant parsing for backend numeric fields that may arrive as `int`, `double`, or `String`
  (`double.tryParse('${json['amount']}')`, `int.tryParse('${json['id']}')`).
- Avoid unrelated private parsing helpers such as `_exampleFromJson` in widgets or repositories when the
  parsing belongs in `models/example_json_converter.dart`.
- For optional nullable fields in `copyWith`, use `ValueGetter<T?>?` so values can be explicitly cleared.

#### Local Database / Draft Tables

Only create a local Drift table when the task truly needs offline drafts or local persistence.

```
lib/src/common/database/tables/example_draft_table.dart
```

Rules:

- Table classes live in `lib/src/common/database/tables/`.
- Add the table import and table class to `@DriftDatabase(tables: [...])` in
  `lib/src/common/database/database.dart`.
- Bump `schemaVersion` in `lib/src/common/database/database.dart`.
- For actual Drift schema changes, add and keep the step-by-step migration file at
  `lib/src/common/database/database.steps.dart`.
- Check `lib/src/common/database/database.dart` again after generation and make sure it imports
  `lib/src/common/database/database.steps.dart` and uses the generated step-by-step migration strategy.
- Follow Drift's migration workflow when changing schema:
  [drift.simonbinder.eu/migrations](https://drift.simonbinder.eu/migrations/).
- Never edit `database.g.dart` manually.
- Run code generation after changing Drift tables.

Example migration pattern from `lib/src/common/database/database.dart`:

```dart
import 'package:avera_construction/src/common/database/database.steps.dart';

@override
int get schemaVersion => 2;

@override
MigrationStrategy get migration => MigrationStrategy(
  onCreate: (m) => m.createAll(),
  onUpgrade: stepByStep(
    from1To2: (migrator, scheme) async {
      await migrator.create(scheme.floorPricingRuleRangesDraftTable);
    },
  ),
);
```

#### Localization

All visible widget text must use localization:

- Add every new user-facing key to both `lib/src/common/localization/intl_en.arb` and
  `lib/src/common/localization/intl_ru.arb`.
- Use `Localization.of(context).exampleKey` in widgets.
- Reuse existing keys before adding new ones.
- Do not hardcode English/Russian text in widgets except temporary debug-only text.
- Never manually edit generated localization files under `lib/src/common/localization/generated/`.

#### Reusable Widgets

If the same UI control appears in more than one feature, put it in `lib/src/common/widget/`.

Rules:

- Keep feature-specific UI inside the feature folder.
- Promote only genuinely reused controls to `common/widget`.
- Do not copy/paste common controls into every feature.
- Reuse existing common widgets for tables, filters, reset/cancel buttons, mobile action buttons,
  status pills, empty/error/loading states, image carousel/viewer, and shimmer placeholders.

---

## Clean Architecture Layers

### 1. Data Layer (`data/`)

The data layer handles data operations and implements repositories that interact with external sources.

#### Example: `example_repository.dart`

```dart
// Interface definition
abstract interface class IExampleRepository {
  Future<List<Example>> example({...});
}

// Implementation
final class ExampleRepositoryImpl implements IExampleRepository {
  ExampleRepositoryImpl({required this.apiClient});

  final ApiClient apiClient;

  @override
  Future<List<Example>> example({...}) async {
    // API call implementation
    final response = await apiClient.get(endpoint, queryParameters: queryParameters);
    // Data transformation logic
  }
}
```

**Key Patterns:**

- Abstract interfaces for testability
- Dependency injection through constructor
- API client abstraction
- Data transformation using converters

### Stream-Returning Methods in Repositories

Repository methods that return `Stream<T>` must always guarantee the stream is eventually closed. Never return a bare `StreamController.stream` without a close path — it leaks resources.

#### Pattern 1 — `onListen` / `onCancel` (lazy, resource-safe)

Code runs only when someone starts listening. Resources are released when the subscriber cancels.

```dart
Stream<R> fn() {
  final controller = StreamController<R>();
  controller
    ..onListen = () {
      // Start emitting values only when the stream is listened to.
      if (!controller.isClosed) controller.add(/* value of type R */);
    }
    ..onCancel = () {
      // Clean up resources when the stream is cancelled.
      if (!controller.isClosed) controller.close();
    };
  return controller.stream;
}
```

Add a mutex or boolean flag to guarantee `close()` is never called while `onListen` is still executing, and to break any loop inside `onListen` when cancellation occurs.

#### Pattern 2 — `async Future` wrapper (simpler, more readable)

The entire emission logic lives in an async closure. The `finally` block guarantees `close()` is always called.

```dart
Stream<R> fn() {
  final controller = StreamController<R>();
  Future<void>(() async {
    try {
      // Your emission logic here, e.g. a for(;;) loop.
      controller.add(r);
    } on Object catch (e, s) {
      controller.addError(e, s);
    } finally {
      controller.close();
    }
  }).ignore();
  return controller.stream;
}
```

The async body can also be placed entirely inside `onListen` instead of a standalone `Future`.

#### One-shot helpers

For simple cases prefer the built-in constructors over a manual controller:

```dart
Stream.value(r)               // single value then done
Stream.fromFuture(future)     // single async value then done
Stream.fromFutures([f1, f2])  // multiple async values then done
```

#### Rule

Every `Stream`-returning repository method must use one of the patterns above. A `StreamController` with no guaranteed `close()` path is always wrong.

---

### 2. Model Layer (`models/`)

Models represent business entities and are immutable.

#### Example: `example.dart` (optional)

```dart
@immutable
class Example {
  const Example({
    required this.id,
    this.title,
    this.amount,
  });

  final int id;
  final String? title;
  final double? amount;

  Example copyWith({
    int? id,
    ValueGetter<String?>? title,
    ValueGetter<double?>? amount,
  }) => Example(
    id: id ?? this.id,
    title: title != null ? title() : this.title,
    amount: amount != null ? amount() : this.amount,
  );
}
```

**Key Patterns:**

- Immutable design with `@immutable` annotation
- `copyWith` method for functional updates

### 3. Controller Layer (`controller/`)

Controllers manage state and business logic using reactive programming patterns.

#### Example: `example_controller.dart` (required)

```dart
@freezed
sealed class ExampleState with _$ExampleState {
  const factory ExampleState.initial() = Example$InitialState;

  const factory ExampleState.inProgress() = Example$InProgressState;

  const factory ExampleState.error({Object? error}) = Example$ErrorState;

  const factory ExampleState.completed(List<Example> examples) = Example$CompletedState;
}

class ExampleController extends StateController<ExampleState>
    with SequentialControllerHandler {
  ExampleController({
    required this.exampleRepository,
    super.initialState = const ExampleState.initial(),
  });

  final IExampleRepository exampleRepository;

  void load() => handle(() async {
    setState(const ExampleState.inProgress());

    final examples = await exampleRepository.example();

    setState(ExampleState.completed(examples));
  }, error: (error, stackTrace) async => setState(ExampleState.error(error: error)));
}
```

**Key Patterns:**

- Freezed for immutable state management
- Dependency injection through constructor
- Sequential handling to prevent race conditions
- State management with loading/error/completed states

### Single Responsibility Principle for Features and Controllers

Every feature folder and every controller must have **one clearly defined domain responsibility**. A responsibility is not a single function — it is a single domain concern.

#### What "one responsibility" means

A controller may have multiple methods as long as they all serve the same domain concern:

```dart
// ✅ Correct — AuthenticationController has one responsibility: managing auth state.
// signIn, signOut, checkToken all answer the same question: "is this user authenticated?"
class AuthenticationController {
  void signIn({required String username, required String password}) => ...
  void signOut() => ...
  void checkToken() => ...
}
```

This is fine. All three methods are facets of the same concern. Splitting them into three separate features would be over-engineering.

#### When to split into separate features

Split when two things have **genuinely independent UI state machines** or **no logical connection at the domain level**.

For example, a writable record feature is split into three features because each has a distinct concern:

```
example/          → "Load and display records in the UI"
example_creation/ → "Manage the create/edit form lifecycle (inProgress, completed, error)"
example_deletion/ → "Manage the delete confirmation lifecycle (inProgress, completed, error)"
```

The creation form and the deletion dialog each need their own `inProgress` / `completed` / `error` state independently. If they shared one controller, a deletion in progress could overwrite the creation form's state — causing wrong UI feedback and broken `PopScope` behaviour. The list (watching a stream) has no state overlap with either mutation. These are separate concerns, so they are separate features.

#### Rules to always follow

- **Group by domain concern, not by function count.** A controller with three related methods is fine. A controller with two unrelated concerns must be split.
- **Create and update may share one feature** when they are conceptually the same action (both write the same record). The create-vs-update decision belongs in the repository, not the controller or widget.
- **Split when UI states are independent.** If two operations each need their own `inProgress` / `completed` / `error` displayed simultaneously or to different widgets, they need separate controllers and separate features.
- **Config widgets own controller lifecycle** — created in `initState`, disposed in `dispose`, never elsewhere.
- **Static factory methods on config widgets** keep all wiring internal and give callers a one-line API.
- **`DroppableControllerHandler`** for mutations. **`SequentialControllerHandler`** for load/watch.
- **`PopScope(canPop: state is! ...InProgressState)`** on every dialog with an async operation.

### Multiple Controllers per Feature

When a feature contains async operations with **different concurrency requirements**, split them into separate controllers — one per async concern. This is correct architecture, not over-engineering.

#### When to split controllers within one feature

Split when two groups of async operations:

- Need different concurrency handlers (`DroppableControllerHandler` vs `SequentialControllerHandler`), or
- Maintain genuinely independent state that must update simultaneously without one overwriting the other.

#### Example — multiple async concerns

```
example/controller/
├── example_controller.dart
├── example_media_controller.dart
└── example_members_controller.dart
```

Each controller handles one async concern. `ExampleMediaController` uses `Droppable` so rapid taps are dropped. `ExampleController` uses `Sequential` so load and refresh are never interleaved. Sharing one controller would force a single concurrency strategy on all three — wrong for at least two of them.

#### Coordination rule

Controllers within the same feature must **never import or depend on each other**. Coordinate them in the **widget layer** via `addListener` or `StateConsumer`'s `listener` parameter. The widget reacts to one controller's state and calls methods on another.

```dart
// ✅ Widget layer coordinates — controllers stay decoupled
exampleController.addListener(() {
  if (exampleController.state is Example$IdleState) {
    exampleMembersController.reset();
    exampleMediaController.reset();
  }
});
```

---

### 4. Widgets Layer (`widgets/`)

The presentation layer handles UI rendering and user interaction. Config-widget scope, responsive
screen selection, and static navigation factories are defined in the feature-conventions section above.

Widget type rules:

- Use `StatefulWidget` for complex widgets, parent/root feature widgets, widgets that own controllers,
  listeners, scroll state, text controllers, focus nodes, animations, or non-trivial callbacks.
- Use `StatelessWidget` for small presentational widgets, usually under 30-50 lines, that only render
  values passed through the constructor.
- When unsure for a parent widget, prefer `StatefulWidget`.

Widget file-size and splitting rules:

- Keep `*_desktop_widget.dart` and `*_mobile_widget.dart` as screen composition files, not long
  files containing every card, row, filter, dialog section, and helper widget.
- Split complex UI into focused Dart files inside the same `widgets/desktop/`, `widgets/mobile/`,
  or nearby feature widget folder. Example:

```text
widgets/
└── mobile/
    ├── example_mobile_widget.dart
    ├── example_mobile_header.dart
    ├── example_mobile_filter_bar.dart
    ├── example_mobile_card.dart
    └── example_mobile_actions.dart
```

- Do not use `part` / `part of` for widget splits. Create normal Dart files and import them.
- Prefer small private widgets in the same file only when the screen remains readable. If the file
  grows large, move those widgets into separate files even if they are used by only one screen.
- Keep business logic in controllers/scopes/data controllers. Extracted widget files should receive
  values and callbacks through constructors instead of reaching into unrelated layers.

#### Example: `example_data_controller.dart` (UI State Management)

```dart
class ExampleDataController with ChangeNotifier {
  String? _search;

  String? get search => _search;

  void setSearch(String? value) {
    final normalized = value?.trim();
    final nextValue = normalized == null || normalized.isEmpty ? null : normalized;
    if (_search == nextValue) return;
    _search = nextValue;
    notifyListeners();
  }

  final List<Example> _selectedExamples = [];

  List<Example> get selectedExamples => _selectedExamples;

  void addExample(final Example example) {
    if (_selectedExamples.contains(example)) return;
    _selectedExamples.add(example);
    notifyListeners();
  }
}
```

**Key Patterns:**

- Uses `ChangeNotifier` mixin for UI state management
- Different from `example_controller.dart` which manages asynchronous operations and application state
- `example_data_controller.dart` specifically manages UI-related state
- Provides getter methods for accessing state values
- Uses `notifyListeners()` to trigger UI updates when state changes
- Includes proper lifecycle management with disposal considerations
- Do not use other state solutions like these packages: Provider, Riverpod, Mobx, Getx, BloC for UI state management for widgets folder

### Modern Dart Constructor Syntax

Use the modern Dart syntax for calling the parent constructor in the super parameter. Instead of the old approach of extending child constructors with explicit `super()` calls, you can now use the `super()` named parameter directly:

```dart
// Modern approach
const ExampleMobileWidget({super.key});

// Rather than the older approach which required more verbose syntax
```

### Using ListenableBuilder for ChangeNotifier

When listening to an `ExampleDataController` (which extends `ChangeNotifier`), use `ListenableBuilder` instead of `ValueListenableBuilder`. `ListenableBuilder` is designed for objects that extend `Listenable` (like `ChangeNotifier`), while `ValueListenableBuilder` is specifically for `ValueNotifier`:

```dart
// Correct approach for ChangeNotifier
ListenableBuilder(
  listenable: exampleDataController,
  builder: (context, child) {
    // Return your widget here
    return const ExampleListWidget();
  },
)

// Rather than ValueListenableBuilder which is for ValueNotifier
```

---

## Dependency Injection Patterns

- Read global dependencies with `Dependencies.of(context)`.
- Repositories expose `abstract interface class IExampleRepository` and implementations receive shared services through constructors.
- Controllers receive repository interfaces through constructors.

---

## Strict Layer Dependency Rule

Within a single feature, the dependency direction is strictly one-way:

```
widgets  →  controller  →  data (repository)
```

**Widgets must never access repositories directly.** All data operations go through the controller. The controller is the only layer that depends on the data layer. Widgets depend only on the controller layer.

**Wrong — widget accessing repository directly:**

```dart
// ❌ NEVER do this inside a widget or widget state
class _ExampleMobileWidgetState extends State<ExampleMobileWidget> {
  @override
  void initState() {
    super.initState();
    final dependencies = Dependencies.of(context);
    // Directly calling a repository from a widget — violates separation of concerns
    ExampleRepositoryImpl(apiClient: dependencies.apiClient).example();
  }
}
```

**Correct — widget depends only on controller:**

```dart
// ✅ Correct approach
class _ExampleMobileWidgetState extends State<ExampleMobileWidget> {
  late final _scope = ExampleScope.of(context);
  late final _controller = _scope.exampleController;

  @override
  void initState() {
    super.initState();
    _controller.load(); // controller handles all data access internally
  }
}
```

The controller encapsulates all repository calls. If a widget needs data, that data must be fetched inside the controller and exposed via state or a getter — never fetched by the widget itself.

This rule applies everywhere: `StatefulWidget` states, `StatelessWidget` build methods, `InheritedWidget` config states, and data controllers (`ChangeNotifier`-based UI controllers). None of these should hold a reference to any `Repository` class.

---

## Development Notes

### Build Runner Command

After creating a new feature or making changes that require code generation, run build runner.
This is required when any touched file includes or introduces:

- `@freezed`
- `freezed` state/model declarations
- `part 'example.freezed.dart';`
- `part 'example.g.dart';`
- Drift tables or database annotations
- JSON serialization annotations
- FlutterGen/pubspec generated assets
- Any other annotation, `part`, or generated-code marker that depends on build runner

Never manually edit generated files such as `*.freezed.dart`, `*.g.dart`, `*.gen.dart`, or files under
`lib/src/common/localization/generated/`.

```bash
dart run build_runner build --delete-conflicting-outputs && dart format lib/
```

This command generates Freezed classes, JSON serializers, Drift files, and other generated code.
