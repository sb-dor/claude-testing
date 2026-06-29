import 'package:control/control.dart';
import 'package:flutter/material.dart';

import '../../../common/dependencies/dependencies.dart';
import '../../../common/localization/generated/l10n.dart';
import '../controller/activity_controller.dart';
import '../data/activity_repository.dart';
import 'activity_heatmap.dart';

/// Exposes the [ActivityController] to the activity subtree.
class ActivityScope extends InheritedWidget {
  const ActivityScope({required this.state, required super.child, super.key});

  final ActivityConfigWidgetState state;

  /// Looks up the nearest host state so descendants can reach the controller.
  static ActivityConfigWidgetState of(BuildContext context) {
    final widget = context
        .getElementForInheritedWidgetOfExactType<ActivityScope>()
        ?.widget;
    assert(widget != null, 'ActivityScope was not found in the widget tree');
    return (widget! as ActivityScope).state;
  }

  @override
  bool updateShouldNotify(covariant ActivityScope oldWidget) => false;
}

/// Notes-list header: owns the [ActivityController] lifecycle, starts watching,
/// and renders the contribution heatmap.
///
/// Used as a `const` list header, so it takes no required params.
class ActivityConfigWidget extends StatefulWidget {
  const ActivityConfigWidget({super.key});

  @override
  State<ActivityConfigWidget> createState() => ActivityConfigWidgetState();
}

class ActivityConfigWidgetState extends State<ActivityConfigWidget> {
  late final ActivityController activityController;

  @override
  void initState() {
    super.initState();
    // Build the controller from app-wide deps and start watching immediately;
    // the state owns the controller for its whole lifetime.
    final dependencies = Dependencies.of(context);
    activityController = ActivityController(
      activityRepository: ActivityRepositoryImpl(
        database: dependencies.database,
      ),
    );
    activityController.watch();
  }

  @override
  void dispose() {
    activityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = Localization.of(context);
    // User-tunable "busiest day" colour the heatmap intensities lerp towards.
    final accent = Color(Dependencies.of(context).preferences.heatmapAccent);
    final theme = Theme.of(context);
    return ActivityScope(
      state: this,
      child: StateConsumer<ActivityController, ActivityState>(
        controller: activityController,
        builder: (context, state, _) {
          // Only the completed state carries a total; everything else shows 0.
          final total = switch (state) {
            Activity$CompletedState(:final total) => total,
            _ => 0,
          };
          return Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Text(
                      l10n.activityTitle,
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        l10n.activitySubtitle(total),
                        style: theme.textTheme.bodySmall,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                _body(context, state, accent),
              ],
            ),
          );
        },
      ),
    );
  }

  /// Maps each [ActivityState] variant to its body: the heatmap when loaded, an
  /// error glyph on failure, and a spinner while idle/loading. Fixed 120px-tall
  /// placeholders keep the header from jumping as state changes.
  Widget _body(BuildContext context, ActivityState state, Color accent) =>
      switch (state) {
        Activity$CompletedState(:final countsByDay) => ActivityHeatmap(
          countsByDay: countsByDay,
          accent: accent,
        ),
        Activity$ErrorState() => const SizedBox(
          height: 120,
          child: Center(child: Icon(Icons.error_outline)),
        ),
        Activity$IdleState() || Activity$InProgressState() => const SizedBox(
          height: 120,
          child: Center(child: CircularProgressIndicator()),
        ),
      };
}
