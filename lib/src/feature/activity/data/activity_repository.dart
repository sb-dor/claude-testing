import '../../../common/database/database.dart';

/// Read side of the activity domain: a reactive map of note-creation counts
/// keyed by local-midnight day.
abstract interface class IActivityRepository {
  /// Emits `{ localMidnightDay: notesCreatedThatDay }` and re-emits whenever
  /// the notes table changes.
  Stream<Map<DateTime, int>> watchDailyCounts();
}

/// Drift-backed implementation: turns the live note table into a per-day count
/// stream by watching the whole table and re-aggregating on every change.
final class ActivityRepositoryImpl implements IActivityRepository {
  ActivityRepositoryImpl({required this.database});

  final AppDatabase database;

  @override
  Stream<Map<DateTime, int>> watchDailyCounts() {
    // Drift's `.watch()` returns a self-managing stream that is closed when the
    // listener cancels, satisfying the "streams must always close" rule.
    return database.select(database.noteTable).watch().map(_aggregateByDay);
  }

  /// Buckets each row's [NoteTableData.createdAt] into its local-midnight day
  /// and tallies the per-day count.
  Map<DateTime, int> _aggregateByDay(List<NoteTableData> rows) {
    final counts = <DateTime, int>{};
    for (final row in rows) {
      final created = row.createdAt;
      // Drop the time-of-day so every note created on the same calendar day
      // collapses onto one local-midnight key (matches [ActivityDay.date]).
      final day = DateTime(created.year, created.month, created.day);
      counts[day] = (counts[day] ?? 0) + 1;
    }
    return counts;
  }
}
