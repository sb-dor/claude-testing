// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a ru locale. All the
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
  String get localeName => 'ru';

  static String m0(count) => "${count} заметок за последний год";

  static String m1(count, date) => "${count} — ${date}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "actionCancel": MessageLookupByLibrary.simpleMessage("Отмена"),
    "actionDelete": MessageLookupByLibrary.simpleMessage("Удалить"),
    "actionPin": MessageLookupByLibrary.simpleMessage("Закрепить"),
    "actionRetry": MessageLookupByLibrary.simpleMessage("Повторить"),
    "actionSave": MessageLookupByLibrary.simpleMessage("Сохранить"),
    "actionUnpin": MessageLookupByLibrary.simpleMessage("Открепить"),
    "activityLess": MessageLookupByLibrary.simpleMessage("Меньше"),
    "activityMore": MessageLookupByLibrary.simpleMessage("Больше"),
    "activitySubtitle": m0,
    "activityTitle": MessageLookupByLibrary.simpleMessage("Активность"),
    "activityTooltip": m1,
    "appTitle": MessageLookupByLibrary.simpleMessage("DevNotes"),
    "errorGeneric": MessageLookupByLibrary.simpleMessage("Что-то пошло не так"),
    "labelPinned": MessageLookupByLibrary.simpleMessage("Закреплено"),
    "languageEnglish": MessageLookupByLibrary.simpleMessage("Английский"),
    "languageLabel": MessageLookupByLibrary.simpleMessage("Язык"),
    "languageRussian": MessageLookupByLibrary.simpleMessage("Русский"),
    "languageSystem": MessageLookupByLibrary.simpleMessage("Системный"),
    "loading": MessageLookupByLibrary.simpleMessage("Загрузка…"),
    "noteContentHint": MessageLookupByLibrary.simpleMessage(
      "Напишите что-нибудь…",
    ),
    "noteContentLabel": MessageLookupByLibrary.simpleMessage("Текст"),
    "noteCreateTitle": MessageLookupByLibrary.simpleMessage("Новая заметка"),
    "noteDeletedMessage": MessageLookupByLibrary.simpleMessage(
      "Заметка удалена",
    ),
    "noteDeletionConfirm": MessageLookupByLibrary.simpleMessage(
      "Заметка будет удалена навсегда. Продолжить?",
    ),
    "noteDeletionTitle": MessageLookupByLibrary.simpleMessage(
      "Удалить заметку",
    ),
    "noteEditTitle": MessageLookupByLibrary.simpleMessage(
      "Редактировать заметку",
    ),
    "noteSavedMessage": MessageLookupByLibrary.simpleMessage(
      "Заметка сохранена",
    ),
    "noteTitleHint": MessageLookupByLibrary.simpleMessage("Без названия"),
    "noteTitleLabel": MessageLookupByLibrary.simpleMessage("Заголовок"),
    "noteUntitled": MessageLookupByLibrary.simpleMessage("Без названия"),
    "notesEmptyHint": MessageLookupByLibrary.simpleMessage(
      "Нажмите +, чтобы создать первую заметку",
    ),
    "notesEmptyTitle": MessageLookupByLibrary.simpleMessage("Пока нет заметок"),
    "notesTitle": MessageLookupByLibrary.simpleMessage("Заметки"),
    "settingsTitle": MessageLookupByLibrary.simpleMessage("Настройки"),
    "sortCreatedAsc": MessageLookupByLibrary.simpleMessage("Сначала старые"),
    "sortCreatedDesc": MessageLookupByLibrary.simpleMessage("Сначала новые"),
    "sortLabel": MessageLookupByLibrary.simpleMessage("Сортировка"),
    "sortTitleAsc": MessageLookupByLibrary.simpleMessage("По заголовку А–Я"),
    "sortUpdatedDesc": MessageLookupByLibrary.simpleMessage(
      "Недавно изменённые",
    ),
    "themeDark": MessageLookupByLibrary.simpleMessage("Тёмная"),
    "themeLabel": MessageLookupByLibrary.simpleMessage("Тема"),
    "themeLight": MessageLookupByLibrary.simpleMessage("Светлая"),
    "themeSystem": MessageLookupByLibrary.simpleMessage("Системная"),
  };
}
