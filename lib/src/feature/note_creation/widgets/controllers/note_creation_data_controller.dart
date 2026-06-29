import 'package:flutter/foundation.dart';

import '../../../notes/models/note.dart';

/// Holds the in-progress form state as an immutable [Note] draft.
///
/// UI widgets read [draft] and write through the setters; the draft is handed to
/// the async controller on save. No-op edits are ignored to avoid needless
/// rebuilds.
class NoteCreationDataController with ChangeNotifier {
  NoteCreationDataController(this._draft);

  Note _draft;

  /// Current edited note.
  Note get draft => _draft;

  void setTitle(String title) {
    if (_draft.title == title) return;
    _draft = _draft.copyWith(title: title);
    notifyListeners();
  }

  void setContent(String content) {
    if (_draft.content == content) return;
    _draft = _draft.copyWith(content: content);
    notifyListeners();
  }

  void setPinned(bool pinned) {
    if (_draft.pinned == pinned) return;
    _draft = _draft.copyWith(pinned: pinned);
    notifyListeners();
  }
}
