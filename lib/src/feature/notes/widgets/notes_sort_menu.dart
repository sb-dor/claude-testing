import 'package:flutter/material.dart';

import '../../../common/dependencies/dependencies.dart';
import '../../../common/localization/generated/l10n.dart';
import '../../../common/model/sort_order.dart';

/// App-bar action that changes the persisted [SortOrder]. Writing to
/// preferences makes [NotesConfigWidget] re-watch with the new order.
class NotesSortMenu extends StatelessWidget {
  const NotesSortMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final preferences = Dependencies.of(context).preferences;
    final l10n = Localization.of(context);
    return PopupMenuButton<SortOrder>(
      icon: const Icon(Icons.sort),
      tooltip: l10n.sortLabel,
      // Preselect the persisted order so the current choice is highlighted.
      initialValue: preferences.sortOrder,
      // Persisting fires PreferencesService's listeners → notes re-watch.
      onSelected: preferences.setSortOrder,
      // One menu item per SortOrder, in declaration order.
      itemBuilder: (context) => SortOrder.values
          .map((o) => PopupMenuItem(value: o, child: Text(o.label(l10n))))
          .toList(),
    );
  }
}

/// Localized label for each [SortOrder].
extension SortOrderLabel on SortOrder {
  String label(Localization l10n) => switch (this) {
    SortOrder.createdDesc => l10n.sortCreatedDesc,
    SortOrder.createdAsc => l10n.sortCreatedAsc,
    SortOrder.updatedDesc => l10n.sortUpdatedDesc,
    SortOrder.titleAsc => l10n.sortTitleAsc,
  };
}
