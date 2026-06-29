import 'package:flutter/material.dart';

import '../../../common/localization/generated/l10n.dart';
import 'note_creation_config_widget.dart';

/// Shared create/edit form body: title field, multiline content field and a
/// pinned toggle. Used by both the mobile and desktop screens.
///
/// Owns its [TextEditingController]s (seeded once from the draft) and writes
/// every edit back to the scope's data controller. The pinned switch rebuilds
/// via [ListenableBuilder] since its value lives in the data controller.
class NoteCreationForm extends StatefulWidget {
  const NoteCreationForm({super.key});

  @override
  State<NoteCreationForm> createState() => _NoteCreationFormState();
}

class _NoteCreationFormState extends State<NoteCreationForm> {
  // ── Field keys ──────────────────────────────────────────────────────────────
  // Stable handles so widget/integration tests can target the inputs regardless
  // of localized labels.
  static const titleFieldKey = ValueKey('note_creation_title_field');
  static const contentFieldKey = ValueKey('note_creation_content_field');

  late final TextEditingController _titleController;
  late final TextEditingController _contentController;

  @override
  void initState() {
    super.initState();
    // Seed the text controllers once from the draft. In edit mode this pre-fills
    // the existing note; in create mode the draft is blank. Subsequent keystrokes
    // flow one-way into the data controller via `onChanged`, so we never re-seed.
    final draft = NoteCreationScope.of(context).dataController.draft;
    _titleController = TextEditingController(text: draft.title);
    _contentController = TextEditingController(text: draft.content);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = Localization.of(context);
    final dataController = NoteCreationScope.of(context).dataController;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        TextField(
          key: titleFieldKey,
          controller: _titleController,
          textInputAction: TextInputAction.next,
          decoration: InputDecoration(
            labelText: l10n.noteTitleLabel,
            hintText: l10n.noteTitleHint,
            border: const OutlineInputBorder(),
          ),
          onChanged: dataController.setTitle,
        ),
        const SizedBox(height: 16),
        TextField(
          key: contentFieldKey,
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
          onChanged: dataController.setContent,
        ),
        const SizedBox(height: 8),
        // The text fields are their own source of truth (TextEditingController),
        // so they push edits out via onChanged without observing the controller.
        // The pinned switch instead *reads* its value back from the data
        // controller, so it must rebuild whenever that value changes — hence the
        // ListenableBuilder scoped to just this tile.
        ListenableBuilder(
          listenable: dataController,
          builder: (context, _) => SwitchListTile(
            title: Text(l10n.labelPinned),
            value: dataController.draft.pinned,
            onChanged: dataController.setPinned,
          ),
        ),
      ],
    );
  }
}
