import 'package:drift/drift.dart';

/// Drift table backing every persisted note.
///
/// Timestamps are stored as UTC `DateTime`s. [createdAt] is what the activity
/// heatmap aggregates by day; [updatedAt] changes on every edit.
class NoteTable extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get title =>
      text().withLength(min: 0, max: 200).withDefault(const Constant(''))();

  TextColumn get content => text().withDefault(const Constant(''))();

  BoolColumn get pinned => boolean().withDefault(const Constant(false))();

  DateTimeColumn get createdAt => dateTime()();

  DateTimeColumn get updatedAt => dateTime()();
}
