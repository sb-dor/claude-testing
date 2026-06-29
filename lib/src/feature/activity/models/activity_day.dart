import 'package:flutter/foundation.dart';

/// Immutable value for a single cell of the contribution heatmap: how many
/// notes were created on [date].
///
/// [date] is always normalized to LOCAL midnight so two instants on the same
/// calendar day collapse to one key/cell.
@immutable
class ActivityDay {
  // The named [date] arg is re-wrapped to its local-midnight day so callers may
  // pass any instant and equality still keys on the calendar day alone.
  ActivityDay({required DateTime date, required this.count})
    : date = DateTime(date.year, date.month, date.day);

  /// Local-midnight day this cell represents.
  final DateTime date;

  /// Number of notes created on [date].
  final int count;

  // Value equality on (day, count) lets the heatmap dedupe and the controller's
  // state compare cheaply.
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ActivityDay && other.date == date && other.count == count;

  @override
  int get hashCode => Object.hash(date, count);
}
