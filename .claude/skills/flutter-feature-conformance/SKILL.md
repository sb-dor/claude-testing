---
name: flutter-feature-conformance
description: Audits a single feature folder (e.g. lib/src/feature/<name>/) for conformance to AI_INSTRUCTIONS.md and consistency with sibling features. Use when the user asks to "check a feature", review/audit a feature or folder for similarities, conventions, structure, or pattern divergence, or before/after scaffolding a new feature.
---
# Feature Conformance & Similarity Checker

Audits one feature folder against the project's target spec (`AI_INSTRUCTIONS.md`), the
MVP-reality overrides (`CLAUDE.md`), and its **sibling features** — then reports where it
conforms, where it diverges, and what to change. This is a **read-only review**: do not edit
feature code unless the user explicitly asks you to apply fixes afterwards.

The rules are NOT hardcoded here on purpose — always read the two spec docs at runtime so this
skill tracks the docs as they evolve.

## Contents
- [Inputs](#inputs)
- [Step 1 — Load the rules](#step-1--load-the-rules)
- [Step 2 — Pick the target and its siblings](#step-2--pick-the-target-and-its-siblings)
- [Step 3 — Run the structural & pattern checks](#step-3--run-the-structural--pattern-checks)
- [Step 4 — Compare against siblings (similarity)](#step-4--compare-against-siblings-similarity)
- [Step 5 — Report](#step-5--report)
- [Conformance dimensions](#conformance-dimensions)
- [Useful commands](#useful-commands)
- [Report template](#report-template)

## Inputs

The user names a feature or a folder. Accept either form:
- a feature name → `lib/src/feature/<name>/`
- an explicit path → use it verbatim (may be any folder, e.g. `lib/src/common/widget/`).

If no target is given, ask which feature/folder to check (or offer to scan every feature and
rank them by divergence).

## Step 1 — Load the rules

Read, in order, and treat as the source of truth (later overrides earlier where they conflict):

1. `AI_INSTRUCTIONS.md` (repo root) — the **target spec**: feature folder layout, the
   config-widget + `Scope`/`InheritedWidget` pattern, controller/state conventions, the strict
   `widgets → controller → data` dependency rule, repository/datasource pattern, JSON converters,
   localization rules, navigation, and the Drift migration workflow.
2. `CLAUDE.md` (repo root) — **MVP reality**: where the current code legitimately diverges from
   the spec (flat features, `XxxConfigInhWidget` naming, fake repositories, no `MobileWebNavigator`,
   commented-out desktop module system, `avera_hotel` package name, `package:ui/ui.dart`, etc.).

Derive the live checklist from these docs — do not rely on memory. When the spec and CLAUDE.md
conflict, **CLAUDE.md (match-the-surrounding-code) wins**, and say so in the finding.

## Step 2 — Pick the target and its siblings

- Confirm the target folder exists: `ls -R lib/src/feature/<name>/` (or the given path).
- Choose 2–3 **sibling features** that are the closest analog to the target so "similarity" is
  meaningful. Good analogs:
  - a list feature → another list feature (e.g. `cash_accounts`, `room_types`, `guests`)
  - a creation/update feature → another `*_creation` / `*_update` feature
  - a by-id/loader feature → another `*_by_id` feature
  - a deletion feature → another `*_deletion` feature
  Pick siblings whose names share a suffix (`_creation`, `_deletion`, `_by_id`) or role with the
  target.

## Step 3 — Run the structural & pattern checks

For the target folder, verify each [conformance dimension](#conformance-dimensions). For every
check, record a status: ✅ conforms · ⚠️ diverges-but-allowed-by-CLAUDE.md · ❌ violates ·
➖ not-applicable. Quote the offending `file:line` for ❌ and ⚠️.

Prefer the project's own tooling and search over guessing:
- structure: `ls`/`find` the folder; compare its subfolders to what the spec mandates and what
  siblings actually have.
- dependency rule: grep imports in `widgets/` for the data layer and in `controller/` for widgets
  (see [Useful commands](#useful-commands)).
- analyzer: run `make analyze` (or `fvm flutter analyze <folder>` / `flutter analyze <folder>`) and
  attribute any warnings/infos that originate in the target folder.

## Step 4 — Compare against siblings (similarity)

For each sibling, line up the analogous files and note structural/naming/shape differences with the
target — these are the "similarities" the user wants surfaced:
- Same file set? (`controller/<x>_controller.dart`, `data/<x>_repository.dart`, `widgets/<x>_config_widget.dart`, `widgets/<x>_screen.dart`, `models/…`).
- Same class-naming scheme? (`I<Name>Repository` / `<Name>RepositoryImpl` / `<Name>RepositoryFakeImpl`; `<Name>Controller`; `<Name>ConfigWidget` + `<Name>ConfigInhWidget`; freezed state union `…$InitialState/…$InProgressState/…$ErrorState/…$CompletedState`).
- Same state-handler mixin choice (`SequentialControllerHandler` for loads, `DroppableControllerHandler` for mutations)?
- Same DI wiring (repos built from `Dependencies.of(context).apiClient`, optional repo overrides for tests/previews)?
- Same load/dispose lifecycle in the config-widget state?

Call out both **missing** pieces (target lacks what every sibling has) and **extra/novel** pieces
(target invents a pattern no sibling uses).

## Step 5 — Report

Produce the [report template](#report-template): a conformance score, a table of findings, the
sibling-similarity diff, and a prioritized, concrete fix list (each fix references `file:line` and
the rule it satisfies). Do not modify code unless the user then asks you to apply the fixes.

## Conformance dimensions

Confirm each against the docs you loaded in Step 1 (this list mirrors `AI_INSTRUCTIONS.md`; the doc
is authoritative if it has changed):

- **Folder layout** — feature lives under `lib/src/feature/<name>/`; uses `widgets/`,
  `controller/`, `data/`, `models/` as the feature needs. (MVP: most features are flat —
  `widgets/<name>_screen.dart` + `widgets/<name>_config_widget.dart`, no desktop/mobile split,
  no separate `*_json_converter.dart`. Don't flag flatness as a violation per CLAUDE.md.)
- **Config-widget + scope** — `<Name>ConfigWidget` (StatefulWidget) creates controllers in
  `initState`, disposes in `dispose`; a `<Name>ConfigInhWidget` (InheritedWidget) exposes
  `state` via `.of(context)`. (Long-lived/common scopes use the `XxxScope` suffix instead.)
- **State management** — async state via `StateController<State>` with a `@freezed` sealed union
  (`Initial`/`InProgress`/`Completed`/`Error`); `SequentialControllerHandler` for load/watch,
  `DroppableControllerHandler` for mutations; observed with `StateConsumer`/`ListenableBuilder`.
  Local UI state via plain `ChangeNotifier` + `ListenableBuilder`. Provider/Riverpod/BLoC/GetX/MobX
  are banned for widget state.
- **Dependency rule** — strict `widgets → controller → data`. Widgets must not import the `data/`
  layer directly; controllers must not import `widgets/`; data must not import controllers/widgets.
- **Repository/datasource** — `I<Name>Repository` interface + `<Name>RepositoryImpl` (+ usually a
  `<Name>RepositoryFakeImpl`); collaborators injected via constructors (`apiClient`), no service
  locator. (MVP: many repos are fakes — fine.)
- **Models & JSON** — entity models immutable with `copyWith`; JSON handled via converters / the
  `Json`/`ApiDate` helpers. (MVP: converters are often inlined; flag only if a sibling clearly
  established a converter file for the same shape.)
- **Localization** — user-facing strings via `Localization.of(context).key`, present in BOTH
  `intl_en.arb` and `intl_ru.arb`; never edit generated delegates. (MVP: many screens hardcode
  Russian — note it, but rank low unless the user is targeting full localization.)
- **Navigation** — in-app navigation via `Navigator.push(context, MaterialPageRoute(builder: (context) => …))` / `octopus`; do NOT use `MobileWebNavigator` (not implemented).
- **Codegen hygiene** — never edit `*.freezed.dart`, `*.g.dart`, `*.gen.dart`, generated l10n; any
  `@freezed`/Drift/JSON/asset change implies a `make generate` (the user runs it — never run it
  yourself).
- **Database** — new/changed Drift tables registered in the `@DriftDatabase` annotation, with
  `schemaVersion` bumped and a step migration added per the doc.

## Useful commands

```bash
# Target structure
find lib/src/feature/<name> -type f | sort

# Dependency-rule violations: widgets importing the data layer
grep -rn "import .*/data/" lib/src/feature/<name>/widgets/

# Dependency-rule violations: controllers importing widgets
grep -rn "import .*/widgets/" lib/src/feature/<name>/controller/

# Banned state libs
grep -rn "package:provider\|package:flutter_riverpod\|package:get/\|package:flutter_bloc\|package:mobx" lib/src/feature/<name>/

# Disallowed navigation helper
grep -rn "MobileWebNavigator" lib/src/feature/<name>/

# Pattern presence (compare counts/locations vs siblings)
grep -rln "ConfigInhWidget\|StateController<\|SequentialControllerHandler\|DroppableControllerHandler\|RepositoryImpl\|RepositoryFakeImpl\|@freezed" lib/src/feature/<name>/

# Hardcoded user-facing strings vs Localization
grep -rn "Localization.of(context)" lib/src/feature/<name>/

# Analyzer (prefer the Makefile; never run `make generate`)
make analyze   # or: fvm flutter analyze lib/src/feature/<name>  /  flutter analyze lib/src/feature/<name>
```

## Report template

```
# Conformance report — lib/src/feature/<name>/

Compared against: AI_INSTRUCTIONS.md + CLAUDE.md
Siblings: <sibling-a>, <sibling-b>, <sibling-c>
Score: <X conform / Y diverge-allowed / Z violate>   ·   Analyzer: <clean | N issues>

## Findings
| Dimension            | Status | Evidence (file:line)        | Note / rule |
|----------------------|--------|-----------------------------|-------------|
| Folder layout        | ✅/⚠️/❌ | …                           | …           |
| Config-widget+scope  | …      | …                           | …           |
| State management     | …      | …                           | …           |
| Dependency rule      | …      | …                           | …           |
| Repository/datasource| …      | …                           | …           |
| Localization         | …      | …                           | …           |
| Navigation           | …      | …                           | …           |
| Codegen hygiene      | …      | …                           | …           |

## Similarity vs siblings
- Missing vs siblings: <files/patterns every sibling has but the target lacks>
- Novel/extra: <patterns the target invents that no sibling uses>
- Naming drift: <class/file names that break the shared scheme>

## Prioritized fixes
1. [❌] <fix> — `file:line` — satisfies <rule>.
2. [⚠️] <fix> — …
(Apply only if the user asks.)
```
