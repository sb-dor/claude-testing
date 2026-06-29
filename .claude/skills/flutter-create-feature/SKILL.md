---
name: flutter-create-feature
description: Use when scaffolding or standing up a NEW feature folder under lib/src/feature/ in this Flutter app — e.g. "add a <x> feature", "create a new feature for <x>", "scaffold a <x> screen/form/dialog". NOT for editing, refactoring, or fixing an existing feature, and NOT for writing tests/previews/docs — only for creating a brand-new feature to the project's architecture conventions.
---

# Create Flutter Feature (scaffold to spec)

Scaffolds a new feature under `lib/src/feature/<name>/` that conforms to this project's
architecture. **[`AI_INSTRUCTIONS.md`](../../../AI_INSTRUCTIONS.md) is authoritative** — its rules
override anything summarized here; read it before generating code. This skill is the *workflow* for
applying that spec to a new feature; it does not replace it.

Trigger only when creating something that does not exist yet. If the user is changing an existing
feature, fixing a bug, or adding tests/previews/docs, this is the wrong skill.

## Step 0 — Read the spec and the closest sibling

1. Read `AI_INSTRUCTIONS.md` (sections "Project Feature Conventions" + "Clean Architecture Layers").
2. Read **one existing sibling** under `lib/src/feature/` that most resembles the target (a list →
   `notes`; a form → `note_creation`; a dialog → `note_deletion`; an id→model loader → `note_by_id`).
   Copy its *real* idioms: the package name, the `control` package usage, the `…Scope` pattern, the
   `Localization` class, repository interface naming. Never invent a different architecture.

## Step 1 — Pick the feature type (split by independent UI state machine)

A list/screen, its create/update form, its delete dialog, and a by-id loader are **separate
features** — each needs its own `inProgress/completed/error` state. Group by domain concern, not
function count.

| The new thing is… | Feature type | Naming | Concurrency handler |
|---|---|---|---|
| A list / dashboard / detail screen / infinite table | List / Screen | `example` | `SequentialControllerHandler` |
| A create **or** edit form (create+update share one feature) | Creation / Update | `example_creation` | `DroppableControllerHandler` |
| A delete confirmation action | Deletion | `example_deletion` | `DroppableControllerHandler` |
| "I have an id, the screen needs the full model" | By-Id Loader | `example_by_id` | `SequentialControllerHandler` |

Building a full CRUD surface usually means scaffolding **several** of these, one folder each.

## Step 2 — Create only the folders that type needs

```
example/                         example_creation/                example_deletion/                example_by_id/
├── controller/                  ├── controller/                  ├── controller/                  ├── controller/
│   └── example_controller.dart  │   └── …_creation_controller…   │   └── …_deletion_controller…   │   └── …_by_id_controller…
├── data/                        ├── data/                        ├── data/                        ├── data/
│   └── example_repository.dart  │   └── …_creation_repository…   │   └── …_deletion_repository…   │   └── …_by_id_repository…
├── models/                      └── widgets/                     └── widgets/                     └── widgets/
│   ├── example.dart                 ├── controllers/                 ├── …_config_widget.dart         ├── …_config_widget.dart
│   └── example_json_converter…      │   └── …_data_controller…       └── …_dialog_widget.dart         └── …_edit_loader_widget.dart
└── widgets/                         ├── desktop/  └── mobile/
    ├── desktop/  └── mobile/        └── …_config_widget.dart
    └── example_config_widget.dart
```

Add `models/` only if the feature owns a domain model (reuse an existing model otherwise). Add
`widgets/desktop` + `widgets/mobile` only when the layout actually differs; add `tablet` only with a
dedicated tablet UI. Add `widgets/controllers/<x>_data_controller.dart` only when there is local
form/filter/search UI state. The `.freezed.dart` file is generated — do not hand-write it.

## Step 3 — Implement each layer (load-bearing rules)

- **One-way dependency:** `widgets → controller → data`. Widgets (incl. `StatefulWidget` states,
  `InheritedWidget` scopes, `ChangeNotifier` data controllers) **never** reference a `Repository`.
- **data/** — `abstract interface class IExampleRepository` + `final class ExampleRepositoryImpl
  implements IExampleRepository`, services injected via constructor. Snake_case API keys + parsing
  live in `models/*_json_converter.dart`, never in widgets. Every `Stream`-returning method must
  guarantee `close()` (`onListen`/`onCancel`, an async wrapper with `finally`, or
  `Stream.value/fromFuture`).
- **controller/** — `@freezed sealed class ExampleState` with
  `Example$Initial/$InProgress/$Completed/$Error` variants; `class ExampleController extends
  StateController<ExampleState> with SequentialControllerHandler` (load/watch) **or**
  `DroppableControllerHandler` (mutations). Controller receives the repo **interface** by
  constructor. No Provider/Riverpod/Bloc/GetX/MobX.
- **models/** — `@immutable`, final fields, `copyWith` using `ValueGetter<T?>?` for nullable fields
  so they can be explicitly cleared.
- **widgets/** — the **config widget owns the controller lifecycle** (create in `initState`, dispose
  in `dispose`), exposes it via `ExampleScope extends InheritedWidget`, and provides static
  factories: `open()` for navigable screens (mobile `Navigator.push(MaterialPageRoute(...))`,
  desktop `DesktopController.setModule(...)`), `show()` for dialogs. Pick layout with
  `context.screenSizeMaybeWhen(orElse: () => const ExampleMobileWidget(), desktop: () => const
  ExampleDesktopWidget())`. Local UI state is a `ChangeNotifier` data controller observed with
  `ListenableBuilder` (not `ValueListenableBuilder`). Deletion dialogs use `StateConsumer` + close on
  `CompletedState` + `PopScope(canPop: state is! …InProgressState)`.
- **DI** — read shared services with `Dependencies.of(context)` inside the config widget; pass them
  into the repository impl, pass the repo into the controller.
- **Localization is mandatory** — add every visible string to **both**
  `lib/src/common/localization/intl_en.arb` and `intl_ru.arb`, use `Localization.of(context).key`.
  Reuse existing keys first. Never hardcode user-facing text; never edit generated localization.
- **Reusable widgets** — promote a control to `lib/src/common/widget/` only if it's used by more than
  one feature; reuse the existing empty/error/loading/dialog widgets.
- **Local DB** — only add a Drift table when offline drafts/persistence are genuinely needed; table
  classes go in `lib/src/common/database/tables/`, register in `@DriftDatabase`, bump `schemaVersion`
  + add the migration step.

## Step 4 — Run codegen (if needed)

If you added `@freezed`, a `part '*.freezed.dart'`/`*.g.dart`, a Drift table, or JSON annotations:

```bash
dart run build_runner build --delete-conflicting-outputs && dart format lib/
```

Never hand-edit `*.freezed.dart`, `*.g.dart`, `*.gen.dart`, or generated localization.

## Step 5 — Verify

- `flutter analyze` is clean on the new files.
- Then audit the new feature with the **flutter-feature-conformance** skill to catch any divergence
  from `AI_INSTRUCTIONS.md` and the sibling features before calling it done.

## Common mistakes

- Putting create + delete in one controller — split them; their async states are independent.
- A widget calling `…RepositoryImpl(...)` directly — route it through the controller.
- Forgetting the `intl_ru.arb` key (English-only is a conformance failure).
- Skipping `build_runner` after adding `@freezed`/Drift/JSON — the `.freezed.dart`/`.g.dart` won't exist.
- Placing feature code directly under `lib/src/` instead of `lib/src/feature/<name>/`.
