// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class Localization {
  Localization();

  static Localization? _current;

  static Localization get current {
    assert(
      _current != null,
      'No instance of Localization was loaded. Try to initialize the Localization delegate before accessing Localization.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<Localization> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = Localization();
      Localization._current = instance;

      return instance;
    });
  }

  static Localization of(BuildContext context) {
    final instance = Localization.maybeOf(context);
    assert(
      instance != null,
      'No instance of Localization present in the widget tree. Did you add Localization.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static Localization? maybeOf(BuildContext context) {
    return Localizations.of<Localization>(context, Localization);
  }

  /// `DevNotes`
  String get appTitle {
    return Intl.message('DevNotes', name: 'appTitle', desc: '', args: []);
  }

  /// `Notes`
  String get notesTitle {
    return Intl.message('Notes', name: 'notesTitle', desc: '', args: []);
  }

  /// `No notes yet`
  String get notesEmptyTitle {
    return Intl.message(
      'No notes yet',
      name: 'notesEmptyTitle',
      desc: '',
      args: [],
    );
  }

  /// `Tap + to create your first note`
  String get notesEmptyHint {
    return Intl.message(
      'Tap + to create your first note',
      name: 'notesEmptyHint',
      desc: '',
      args: [],
    );
  }

  /// `New note`
  String get noteCreateTitle {
    return Intl.message(
      'New note',
      name: 'noteCreateTitle',
      desc: '',
      args: [],
    );
  }

  /// `Edit note`
  String get noteEditTitle {
    return Intl.message('Edit note', name: 'noteEditTitle', desc: '', args: []);
  }

  /// `Title`
  String get noteTitleLabel {
    return Intl.message('Title', name: 'noteTitleLabel', desc: '', args: []);
  }

  /// `Untitled`
  String get noteTitleHint {
    return Intl.message('Untitled', name: 'noteTitleHint', desc: '', args: []);
  }

  /// `Content`
  String get noteContentLabel {
    return Intl.message(
      'Content',
      name: 'noteContentLabel',
      desc: '',
      args: [],
    );
  }

  /// `Write something…`
  String get noteContentHint {
    return Intl.message(
      'Write something…',
      name: 'noteContentHint',
      desc: '',
      args: [],
    );
  }

  /// `Untitled`
  String get noteUntitled {
    return Intl.message('Untitled', name: 'noteUntitled', desc: '', args: []);
  }

  /// `Save`
  String get actionSave {
    return Intl.message('Save', name: 'actionSave', desc: '', args: []);
  }

  /// `Cancel`
  String get actionCancel {
    return Intl.message('Cancel', name: 'actionCancel', desc: '', args: []);
  }

  /// `Delete`
  String get actionDelete {
    return Intl.message('Delete', name: 'actionDelete', desc: '', args: []);
  }

  /// `Try again`
  String get actionRetry {
    return Intl.message('Try again', name: 'actionRetry', desc: '', args: []);
  }

  /// `Pin`
  String get actionPin {
    return Intl.message('Pin', name: 'actionPin', desc: '', args: []);
  }

  /// `Unpin`
  String get actionUnpin {
    return Intl.message('Unpin', name: 'actionUnpin', desc: '', args: []);
  }

  /// `Pinned`
  String get labelPinned {
    return Intl.message('Pinned', name: 'labelPinned', desc: '', args: []);
  }

  /// `Delete note`
  String get noteDeletionTitle {
    return Intl.message(
      'Delete note',
      name: 'noteDeletionTitle',
      desc: '',
      args: [],
    );
  }

  /// `This note will be permanently deleted. Continue?`
  String get noteDeletionConfirm {
    return Intl.message(
      'This note will be permanently deleted. Continue?',
      name: 'noteDeletionConfirm',
      desc: '',
      args: [],
    );
  }

  /// `Note saved`
  String get noteSavedMessage {
    return Intl.message(
      'Note saved',
      name: 'noteSavedMessage',
      desc: '',
      args: [],
    );
  }

  /// `Note deleted`
  String get noteDeletedMessage {
    return Intl.message(
      'Note deleted',
      name: 'noteDeletedMessage',
      desc: '',
      args: [],
    );
  }

  /// `Something went wrong`
  String get errorGeneric {
    return Intl.message(
      'Something went wrong',
      name: 'errorGeneric',
      desc: '',
      args: [],
    );
  }

  /// `Loading…`
  String get loading {
    return Intl.message('Loading…', name: 'loading', desc: '', args: []);
  }

  /// `Activity`
  String get activityTitle {
    return Intl.message('Activity', name: 'activityTitle', desc: '', args: []);
  }

  /// `{count} notes in the last year`
  String activitySubtitle(int count) {
    return Intl.message(
      '$count notes in the last year',
      name: 'activitySubtitle',
      desc: '',
      args: [count],
    );
  }

  /// `{count} on {date}`
  String activityTooltip(int count, String date) {
    return Intl.message(
      '$count on $date',
      name: 'activityTooltip',
      desc: '',
      args: [count, date],
    );
  }

  /// `Less`
  String get activityLess {
    return Intl.message('Less', name: 'activityLess', desc: '', args: []);
  }

  /// `More`
  String get activityMore {
    return Intl.message('More', name: 'activityMore', desc: '', args: []);
  }

  /// `Sort`
  String get sortLabel {
    return Intl.message('Sort', name: 'sortLabel', desc: '', args: []);
  }

  /// `Newest first`
  String get sortCreatedDesc {
    return Intl.message(
      'Newest first',
      name: 'sortCreatedDesc',
      desc: '',
      args: [],
    );
  }

  /// `Oldest first`
  String get sortCreatedAsc {
    return Intl.message(
      'Oldest first',
      name: 'sortCreatedAsc',
      desc: '',
      args: [],
    );
  }

  /// `Recently edited`
  String get sortUpdatedDesc {
    return Intl.message(
      'Recently edited',
      name: 'sortUpdatedDesc',
      desc: '',
      args: [],
    );
  }

  /// `Title A–Z`
  String get sortTitleAsc {
    return Intl.message('Title A–Z', name: 'sortTitleAsc', desc: '', args: []);
  }

  /// `Theme`
  String get themeLabel {
    return Intl.message('Theme', name: 'themeLabel', desc: '', args: []);
  }

  /// `System`
  String get themeSystem {
    return Intl.message('System', name: 'themeSystem', desc: '', args: []);
  }

  /// `Light`
  String get themeLight {
    return Intl.message('Light', name: 'themeLight', desc: '', args: []);
  }

  /// `Dark`
  String get themeDark {
    return Intl.message('Dark', name: 'themeDark', desc: '', args: []);
  }

  /// `Settings`
  String get settingsTitle {
    return Intl.message('Settings', name: 'settingsTitle', desc: '', args: []);
  }

  /// `Language`
  String get languageLabel {
    return Intl.message('Language', name: 'languageLabel', desc: '', args: []);
  }

  /// `System`
  String get languageSystem {
    return Intl.message('System', name: 'languageSystem', desc: '', args: []);
  }

  /// `English`
  String get languageEnglish {
    return Intl.message('English', name: 'languageEnglish', desc: '', args: []);
  }

  /// `Russian`
  String get languageRussian {
    return Intl.message('Russian', name: 'languageRussian', desc: '', args: []);
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<Localization> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ru'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<Localization> load(Locale locale) => Localization.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
