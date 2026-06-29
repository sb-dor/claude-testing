import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../common/localization/generated/l10n.dart';

/// GitHub-style contribution grid: 7 rows (weekdays) x ~53 columns (weeks),
/// oldest week on the left and the current week on the right. Each cell is a
/// rounded square coloured by how many notes were created that day.
class ActivityHeatmap extends StatelessWidget {
  const ActivityHeatmap({
    required this.countsByDay,
    required this.accent,
    super.key,
  });

  /// Per-day counts keyed by local-midnight day.
  final Map<DateTime, int> countsByDay;

  /// Accent colour the busiest days lerp towards.
  final Color accent;

  /// Side length of one day square, in logical pixels.
  static const double _cell = 13;

  /// Padding between adjacent cells (applied as `_gap / 2` on each side).
  static const double _gap = 3;

  /// Number of trailing days the grid spans (53 weeks × 7 = 371). Slightly more
  /// than a year so the leftmost partial week always has cells to fill.
  static const int _spanDays = 371;

  @override
  Widget build(BuildContext context) {
    final l10n = Localization.of(context);
    final empty = Theme.of(context).colorScheme.surfaceContainerHighest;

    // Anchor on today (local midnight) and walk back so the last column ends on
    // the current week. Saturday-end columns keep weekdays aligned per column.
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    // weekday: Mon=1..Sun=7 → days remaining until the end of this week (Sun).
    // Padding to Sunday makes the final column a full week, so trailing future
    // days render as blanks instead of clipping today's column short.
    final daysToWeekEnd = DateTime.daysPerWeek - today.weekday;
    final lastColumnEnd = today.add(Duration(days: daysToWeekEnd));
    // Walk back exactly _spanDays (inclusive of lastColumnEnd) to the window's
    // first day; `start` lands on a Monday so each column is one Mon→Sun week.
    final start = lastColumnEnd.subtract(const Duration(days: _spanDays - 1));

    // Emit one Column per week, advancing the cursor 7 days at a time. Each
    // inner loop fills that week's 7 day-cells top (Mon) to bottom (Sun).
    final columns = <Widget>[];
    var cursor = start;
    while (!cursor.isAfter(lastColumnEnd)) {
      final week = <Widget>[];
      for (var d = 0; d < DateTime.daysPerWeek; d++) {
        final day = cursor.add(Duration(days: d));
        // Future days (after today) render as blank empty cells.
        final isFuture = day.isAfter(today);
        final count = isFuture ? 0 : (countsByDay[day] ?? 0);
        week.add(
          Padding(
            padding: const EdgeInsets.all(_gap / 2),
            child: _Cell(
              color: isFuture ? Colors.transparent : _colorFor(count, empty),
              tooltip: isFuture
                  ? null
                  : l10n.activityTooltip(count, DateFormat.yMMMd().format(day)),
            ),
          ),
        );
      }
      columns.add(Column(mainAxisSize: MainAxisSize.min, children: week));
      cursor = cursor.add(const Duration(days: DateTime.daysPerWeek));
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisSize: MainAxisSize.min,
      children: [
        SingleChildScrollView(
          // `reverse` opens scrolled to the end (most recent weeks).
          reverse: true,
          scrollDirection: Axis.horizontal,
          child: Row(mainAxisSize: MainAxisSize.min, children: columns),
        ),
        const SizedBox(height: 8),
        _Legend(empty: empty, accent: accent, l10n: l10n, colorFor: _colorFor),
      ],
    );
  }

  /// Buckets a count into one of five intensities (none, then 1, 2, 3-4, 5+).
  ///
  /// `t` is the lerp fraction from the [empty] base toward [accent]: more notes
  /// → larger `t` → a colour closer to the accent. Zero/negative counts stay the
  /// neutral empty colour rather than the faintest accent tint.
  Color _colorFor(int count, Color empty) {
    if (count <= 0) return empty;
    final double t = switch (count) {
      1 => 0.30,
      2 => 0.50,
      3 || 4 => 0.75,
      _ => 1.0,
    };
    return Color.lerp(empty, accent, t) ?? accent;
  }
}

/// One rounded day square. Wrapped in a [Tooltip] only when [tooltip] is
/// non-null (legend swatches and blank future cells pass null).
class _Cell extends StatelessWidget {
  const _Cell({required this.color, this.tooltip});

  final Color color;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    final square = Container(
      width: ActivityHeatmap._cell,
      height: ActivityHeatmap._cell,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(3),
      ),
    );
    if (tooltip == null) return square;
    return Tooltip(message: tooltip!, child: square);
  }
}

/// "Less [ ][ ][ ][ ][ ] More" intensity legend.
class _Legend extends StatelessWidget {
  const _Legend({
    required this.empty,
    required this.accent,
    required this.l10n,
    required this.colorFor,
  });

  final Color empty;
  final Color accent;
  final Localization l10n;

  /// Shared with [ActivityHeatmap._colorFor] so legend swatches use the exact
  /// same count→colour mapping as the real grid cells.
  final Color Function(int count, Color empty) colorFor;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.bodySmall;
    // Sample counts that map onto each of the five intensity buckets.
    const samples = [0, 1, 2, 3, 5];
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(l10n.activityLess, style: style),
        const SizedBox(width: 4),
        for (final count in samples)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 1),
            child: _Cell(color: colorFor(count, empty)),
          ),
        const SizedBox(width: 4),
        Text(l10n.activityMore, style: style),
      ],
    );
  }
}
