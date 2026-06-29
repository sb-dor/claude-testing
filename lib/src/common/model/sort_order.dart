/// How the notes list is ordered. Persisted via [PreferencesService].
enum SortOrder {
  /// Newest creation date first.
  createdDesc,

  /// Oldest creation date first.
  createdAsc,

  /// Most recently edited first.
  updatedDesc,

  /// Title A→Z.
  titleAsc;

  /// Stable key for persistence — never use `index`, which reorders on enum edits.
  String get storageKey => name;

  static SortOrder fromStorageKey(String? key) {
    for (final order in SortOrder.values) {
      if (order.name == key) return order;
    }
    return SortOrder.createdDesc;
  }
}
