// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'en';

  static String m0(count) => "${count} notes in the last year";

  static String m1(count, date) => "${count} on ${date}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "actionCancel": MessageLookupByLibrary.simpleMessage("Cancel"),
    "actionDelete": MessageLookupByLibrary.simpleMessage("Delete"),
    "actionPin": MessageLookupByLibrary.simpleMessage("Pin"),
    "actionRetry": MessageLookupByLibrary.simpleMessage("Try again"),
    "actionSave": MessageLookupByLibrary.simpleMessage("Save"),
    "actionUnpin": MessageLookupByLibrary.simpleMessage("Unpin"),
    "activityLess": MessageLookupByLibrary.simpleMessage("Less"),
    "activityMore": MessageLookupByLibrary.simpleMessage("More"),
    "activitySubtitle": m0,
    "activityTitle": MessageLookupByLibrary.simpleMessage("Activity"),
    "activityTooltip": m1,
    "appTitle": MessageLookupByLibrary.simpleMessage("DevNotes"),
    "errorGeneric": MessageLookupByLibrary.simpleMessage(
      "Something went wrong",
    ),
    "labelPinned": MessageLookupByLibrary.simpleMessage("Pinned"),
    "languageEnglish": MessageLookupByLibrary.simpleMessage("English"),
    "languageLabel": MessageLookupByLibrary.simpleMessage("Language"),
    "languageRussian": MessageLookupByLibrary.simpleMessage("Russian"),
    "languageSystem": MessageLookupByLibrary.simpleMessage("System"),
    "loading": MessageLookupByLibrary.simpleMessage("Loading…"),
    "noteContentHint": MessageLookupByLibrary.simpleMessage("Write something…"),
    "noteContentLabel": MessageLookupByLibrary.simpleMessage("Content"),
    "noteCreateTitle": MessageLookupByLibrary.simpleMessage("New note"),
    "noteDeletedMessage": MessageLookupByLibrary.simpleMessage("Note deleted"),
    "noteDeletionConfirm": MessageLookupByLibrary.simpleMessage(
      "This note will be permanently deleted. Continue?",
    ),
    "noteDeletionTitle": MessageLookupByLibrary.simpleMessage("Delete note"),
    "noteEditTitle": MessageLookupByLibrary.simpleMessage("Edit note"),
    "noteSavedMessage": MessageLookupByLibrary.simpleMessage("Note saved"),
    "noteTitleHint": MessageLookupByLibrary.simpleMessage("Untitled"),
    "noteTitleLabel": MessageLookupByLibrary.simpleMessage("Title"),
    "noteUntitled": MessageLookupByLibrary.simpleMessage("Untitled"),
    "notesEmptyHint": MessageLookupByLibrary.simpleMessage(
      "Tap + to create your first note",
    ),
    "notesEmptyTitle": MessageLookupByLibrary.simpleMessage("No notes yet"),
    "notesTitle": MessageLookupByLibrary.simpleMessage("Notes"),
    "settingsTitle": MessageLookupByLibrary.simpleMessage("Settings"),
    "sortCreatedAsc": MessageLookupByLibrary.simpleMessage("Oldest first"),
    "sortCreatedDesc": MessageLookupByLibrary.simpleMessage("Newest first"),
    "sortLabel": MessageLookupByLibrary.simpleMessage("Sort"),
    "sortTitleAsc": MessageLookupByLibrary.simpleMessage("Title A–Z"),
    "sortUpdatedDesc": MessageLookupByLibrary.simpleMessage("Recently edited"),
    "themeDark": MessageLookupByLibrary.simpleMessage("Dark"),
    "themeLabel": MessageLookupByLibrary.simpleMessage("Theme"),
    "themeLight": MessageLookupByLibrary.simpleMessage("Light"),
    "themeSystem": MessageLookupByLibrary.simpleMessage("System"),
  };
}
