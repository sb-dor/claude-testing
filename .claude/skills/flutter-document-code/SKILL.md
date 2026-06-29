---
name: flutter-document-code
description: Adds comprehensive explanatory comments (dartdoc + inline) to functions, classes, fields, and non-obvious logic in a file, folder, or feature — without changing behavior. Use when the user asks to comment, document, annotate, or explain code, or to add doc comments to a class/function/feature.
---
# Document Code (comprehensive comments)

Adds high-quality comments to existing Dart/Flutter code: `///` dartdoc on public APIs and
`//` inline notes on non-obvious logic, explaining **why** the code does what it does. This is a
**comments-only** change — never alter code, behavior, names, formatting of statements, or imports.

The goal is comments a new teammate would actually want: intent, invariants, edge cases, and the
reason behind non-obvious choices — not a restatement of the syntax.

## Contents
- [Inputs](#inputs)
- [Step 1 — Understand before writing](#step-1--understand-before-writing)
- [Step 2 — What to comment (and what not to)](#step-2--what-to-comment-and-what-not-to)
- [Step 3 — House style](#step-3--house-style)
- [Step 4 — Verify](#step-4--verify)
- [Examples](#examples)

## Inputs

The user names a target: a file, a folder/feature, or a specific class/function. If none is given,
ask. For a folder/feature, document each non-generated `.dart` file; **skip generated files**
(`*.freezed.dart`, `*.g.dart`, `*.gen.dart`, `database.g.dart`, anything under
`lib/src/common/localization/generated/`).

## Step 1 — Understand before writing

Read the target file fully, plus enough of its collaborators to know the real intent — **never
guess**. For each symbol, confirm what it actually does:
- a controller's state union and which handler mixin it uses (load vs mutation);
- a repository method's endpoint, params, and return shape;
- a widget's constructor params and what drives its rebuilds;
- non-obvious math/conditions (date-overlap, pagination, filtering) — trace the logic so the comment
  is correct.
If a comment would require a claim you can't verify from the code, investigate or omit it. A wrong
comment is worse than none.

## Step 2 — What to comment (and what not to)

**Do comment:**
- **Every public class / mixin / extension / enum** — one `///` line on its role, plus a second
  sentence when there's a non-obvious responsibility or constraint.
- **Public methods / constructors** — what it does, important params (especially flags), return
  value, side effects, and edge cases. Document *why* a parameter exists when it isn't obvious
  (e.g. `keepPrevious` keeps old rows on screen during a reload).
- **Public fields** — a short `///` when the name alone doesn't convey purpose or units.
- **Non-obvious logic** — `//` above the block: the reason, the invariant it preserves, the bug it
  avoids, or the spec/web behavior it mirrors. Overlap checks, off-by-one date handling, ordering
  requirements (“dates before room — setCheckIn resets the room”), and any workaround deserve a note.
- **Enum values** with non-obvious meaning or an API-string mapping.

**Do NOT comment:**
- Trivially obvious code (`i++ // increment i`, `final name = ...; // the name`).
- Restating the signature in prose (`/// Builds the widget.` on `build`).
- Getters/setters whose name says everything.
- Generated code, or `@override build` unless it has surprising structure worth flagging.
Match the **existing comment density and idiom** of the surrounding code — if a file is already
well-commented, fill gaps; don't double up.

## Step 3 — House style

Mirror the conventions already used across this repo:
- **Dartdoc** with `///` directly above the declaration (no blank line between comment and code).
- First sentence is a concise summary ending with a period; add detail in following sentences.
- Reference other symbols with square brackets: `/// Drives [CalendarController.load].`
- **Section dividers** inside large classes, the repo's existing format:
  `// ── State ──────────────────────────────────────────────────────────────────`
  (use the same box-drawing dashes; common sections: `State`, `Getters`, `Mutations`, `Lifecycle`).
- Inline `//` notes sit **above** the line/block they explain, not trailing, for anything longer
  than a few words.
- Keep lines within the 100-char page width (`analysis_options.yaml`).
- Write in the same language as existing comments (English for code comments here; user-facing
  strings stay Russian and are not comments).
- Be precise and terse — explain the non-obvious, skip the obvious.

## Step 4 — Verify

- Re-read the diff: confirm **only comments/whitespace changed** — no statements moved or edited.
- Run the analyzer on the touched files and fix any comment-related lints (e.g.
  `dangling_library_doc_comments` → attach `///` to a declaration or use `library;`; avoid
  `unintended_html_in_doc_comment` from raw `<...>` — wrap generics in backticks like
  `` [`List<Room>`] ``):
  ```bash
  make analyze   # or: fvm flutter analyze <path>  /  flutter analyze <path>
  ```
- Do not run `make generate` / build_runner. Comments never need codegen.

## Examples

### Class + fields + sections (controller)
```dart
/// Loads the paginated reservation list for one property and exposes it as a
/// [ReservationsState] union. Status changes route through [updateStatus], which
/// reloads the current page so the list reflects the new status.
final class ReservationsController extends StateController<ReservationsState>
    with SequentialControllerHandler {
  // ── Dependencies ────────────────────────────────────────────────────────────
  final IReservationsRepository _repo;

  /// Remembered so [updateStatus] can reload the same property after a change.
  int? _currentPropertyId;

  // ── Commands ────────────────────────────────────────────────────────────────

  /// Loads page 1 for [propertyId], optionally narrowed to [statusFilter].
  /// Emits `inProgress` then `completed` (or `error`); `hasMore` drives
  /// [paginate].
  void load({required int propertyId, ReservationStatus? statusFilter}) => ...;
}
```

### Non-obvious logic (date overlap)
```dart
// A reservation overlaps the visible range when it starts before the range ends
// AND ends after it starts — half-open [start, end). Using the real datetimes
// (not whole days) keeps the checkout day covered while its time is still within
// the window; this fixes the dropped last day seen with day-granular compares.
if (r.checkIn.isBefore(rangeEnd) && r.checkOut.isAfter(rangeStart)) booked++;
```

### Parameter intent (flag that isn't self-explanatory)
```dart
/// Reloads the current range. When [keepPrevious] is true (a month was appended)
/// the already-loaded rows stay on screen with a minor indicator instead of a
/// full spinner — avoids blanking the grid on every range tweak.
void load({bool keepPrevious = false}) => ...;
```

### Widget constructor
```dart
/// One collapsible room card: a tappable header (number, price, free/occupied/
/// booked chips, chevron) and — only when [expanded] — its [CalendarGrid].
class CalendarRoomTimeline extends StatelessWidget {
  const CalendarRoomTimeline({
    super.key,
    required this.row,
    /// Hours when true (daily view); whole days otherwise — drives cell width
    /// and the overlap window.
    required this.hourly,
    ...
  });
}
```
