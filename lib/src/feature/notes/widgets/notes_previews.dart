import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import '../../../common/localization/generated/l10n.dart';
import '../../../common/widget/empty_state_widget.dart';
import '../models/note.dart';
import 'notes_note_card.dart';

/// Widget previews for the leaf notes widgets that render from plain sample data
/// (no live database or [Dependencies] required).
///
/// The DB-backed pieces ([NotesListView], the config widget, the sort menu —
/// which reads `Dependencies.of(context).preferences`) are intentionally not
/// previewed here: they need real services the previewer cannot supply.

/// Wraps [child] in a localized [MaterialApp] + [Scaffold] so widgets that call
/// `Localization.of(context)` (and Material widgets needing localizations)
/// render in isolation.
Widget _previewHost(Widget child) => MaterialApp(
  debugShowCheckedModeBanner: false,
  locale: const Locale('en'),
  localizationsDelegates: const [
    Localization.delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ],
  supportedLocales: Localization.delegate.supportedLocales,
  home: Scaffold(body: Center(child: child)),
);

/// Fixed timestamp so previews are deterministic across rebuilds.
final DateTime _sampleDate = DateTime(2026, 6, 1, 9, 30);

Note _sampleNote({
  String title = 'Shopping list',
  String content = 'Milk, eggs, bread and a fresh pack of coffee beans.',
  bool pinned = false,
}) => Note(
  id: 1,
  title: title,
  content: content,
  pinned: pinned,
  createdAt: _sampleDate,
  updatedAt: _sampleDate,
);

@Preview(name: 'Note card · default', group: 'Notes')
Widget notesNoteCardPreview() => _previewHost(
  NotesNoteCard(note: _sampleNote(), onTap: () {}, onDelete: () {}),
);

@Preview(name: 'Note card · pinned', group: 'Notes')
Widget notesNoteCardPinnedPreview() => _previewHost(
  NotesNoteCard(
    note: _sampleNote(title: 'Release checklist', pinned: true),
    onTap: () {},
    onDelete: () {},
  ),
);

@Preview(name: 'Note card · untitled & empty', group: 'Notes')
Widget notesNoteCardEmptyPreview() => _previewHost(
  NotesNoteCard(
    note: _sampleNote(title: '   ', content: ''),
    onTap: () {},
    onDelete: () {},
  ),
);

@Preview(name: 'Empty state', group: 'Notes')
Widget notesEmptyStatePreview() => _previewHost(
  const EmptyStateWidget(
    title: 'No notes yet',
    hint: 'Tap + to create your first note',
  ),
);
