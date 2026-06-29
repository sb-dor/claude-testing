import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import '../../../common/localization/generated/l10n.dart';
import '../models/activity_day.dart';
import 'activity_heatmap.dart';

/// Wraps a previewed widget in the same localized [MaterialApp] scaffolding the
/// real app provides, so [ActivityHeatmap]'s `Localization.of(context)` and
/// theme lookups resolve. Centered with padding so the grid isn't clipped.
Widget _wrap(Widget child) => MaterialApp(
  debugShowCheckedModeBanner: false,
  localizationsDelegates: const [
    Localization.delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ],
  supportedLocales: Localization.delegate.supportedLocales,
  home: Scaffold(
    body: Center(
      child: Padding(padding: const EdgeInsets.all(12), child: child),
    ),
  ),
);

/// Deterministic sample counts keyed by local-midnight day, walking back from
/// today. Counts cycle 0..6 so every intensity bucket (none, 1, 2, 3-4, 5+) is
/// represented in the rendered grid.
List<ActivityDay> _sampleDays() {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  return [
    for (var i = 0; i < 180; i++)
      ActivityDay(
        date: today.subtract(Duration(days: i)),
        // Skip every 3rd day (count 0) so empty cells also show.
        count: i % 3 == 0 ? 0 : (i % 7),
      ),
  ];
}

/// Converts the sample list into the `{day: count}` shape the heatmap consumes.
Map<DateTime, int> _sampleCountsByDay() => {
  for (final day in _sampleDays()) day.date: day.count,
};

@Preview(name: 'Activity heatmap — green accent')
Widget activityHeatmapGreenPreview() => _wrap(
  ActivityHeatmap(
    countsByDay: _sampleCountsByDay(),
    accent: const Color(0xFF39D353),
  ),
);

@Preview(name: 'Activity heatmap — blue accent')
Widget activityHeatmapBluePreview() => _wrap(
  ActivityHeatmap(
    countsByDay: _sampleCountsByDay(),
    accent: const Color(0xFF2F81F7),
  ),
);

@Preview(name: 'Activity heatmap — empty')
Widget activityHeatmapEmptyPreview() =>
    _wrap(const ActivityHeatmap(countsByDay: {}, accent: Color(0xFF39D353)));
