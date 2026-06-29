import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import '../../../common/localization/generated/l10n.dart';
import '../../notes/models/note.dart';
import 'controllers/note_creation_data_controller.dart';

/// Widget previews for the note-creation form.
///
/// The real [NoteCreationForm] reads its draft from a [NoteCreationScope], which
/// in turn needs the live [NoteCreationConfigWidgetState] (and therefore the
/// database) to exist. To render in the previewer **without any DB or
/// dependency wiring**, these previews drive an identical field layout straight
/// from a stand-alone [NoteCreationDataController] seeded with sample drafts —
/// one blank ("New note") and one pre-filled ("Edit note") — so both sides of
/// the create/edit duality are visible.

/// Empty draft: how the form looks when creating a brand-new note.
@Preview(name: 'Note form — create (empty)')
Widget noteCreationCreatePreview() =>
    _NoteCreationFormPreview(title: 'New note', draft: Note.draft());

/// Pre-filled, pinned draft: how the form looks when editing an existing note.
@Preview(name: 'Note form — edit (pre-filled)')
Widget noteCreationEditPreview() => _NoteCreationFormPreview(
  title: 'Edit note',
  draft: Note.draft().copyWith(
    id: 7,
    title: 'Shopping list',
    content: 'Milk, eggs, coffee beans, and a new notebook.',
    pinned: true,
  ),
);

/// Localized [MaterialApp] host that mirrors [NoteCreationForm]'s body, fed by a
/// local [NoteCreationDataController] so it renders offline.
class _NoteCreationFormPreview extends StatefulWidget {
  const _NoteCreationFormPreview({required this.title, required this.draft});

  final String title;
  final Note draft;

  @override
  State<_NoteCreationFormPreview> createState() =>
      _NoteCreationFormPreviewState();
}

class _NoteCreationFormPreviewState extends State<_NoteCreationFormPreview> {
  late final NoteCreationDataController _dataController =
      NoteCreationDataController(widget.draft);
  late final TextEditingController _titleController = TextEditingController(
    text: widget.draft.title,
  );
  late final TextEditingController _contentController = TextEditingController(
    text: widget.draft.content,
  );

  @override
  void dispose() {
    _dataController.dispose();
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    localizationsDelegates: const [
      Localization.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    supportedLocales: Localization.delegate.supportedLocales,
    home: Builder(
      builder: (context) {
        final l10n = Localization.of(context);
        return Scaffold(
          appBar: AppBar(
            title: Text(widget.title),
            actions: [
              TextButton(onPressed: () {}, child: Text(l10n.actionSave)),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              TextField(
                controller: _titleController,
                decoration: InputDecoration(
                  labelText: l10n.noteTitleLabel,
                  hintText: l10n.noteTitleHint,
                  border: const OutlineInputBorder(),
                ),
                onChanged: _dataController.setTitle,
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _contentController,
                minLines: 5,
                maxLines: null,
                keyboardType: TextInputType.multiline,
                decoration: InputDecoration(
                  labelText: l10n.noteContentLabel,
                  hintText: l10n.noteContentHint,
                  border: const OutlineInputBorder(),
                  alignLabelWithHint: true,
                ),
                onChanged: _dataController.setContent,
              ),
              const SizedBox(height: 8),
              ListenableBuilder(
                listenable: _dataController,
                builder: (context, _) => SwitchListTile(
                  title: Text(l10n.labelPinned),
                  value: _dataController.draft.pinned,
                  onChanged: _dataController.setPinned,
                ),
              ),
            ],
          ),
        );
      },
    ),
  );
}
