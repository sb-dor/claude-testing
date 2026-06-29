import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import 'tables/note_table.dart';

part 'database.g.dart';

/// Single app-wide Drift database. All features read/write through repositories
/// that receive this instance via [Dependencies]; widgets never touch it.
///
/// When the schema changes, bump [schemaVersion] and add a step-by-step
/// migration in `database.steps.dart` (see AI_INSTRUCTIONS.md → Local Database).
@DriftDatabase(tables: [NoteTable])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
    : super(executor ?? driftDatabase(name: 'devnotes'));

  @override
  int get schemaVersion => 1;
}
