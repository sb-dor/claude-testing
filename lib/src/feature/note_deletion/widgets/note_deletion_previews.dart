import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import '../../../common/localization/generated/l10n.dart';
import '../../../common/widget/adaptive_dialog_widget.dart';

/// Widget previews for the note-deletion confirmation dialog.
///
/// The live [NoteDeletionDialogWidget] reads its controller/note-id from a
/// [NoteDeletionScope] whose config widget builds a DB-backed controller, so it
/// cannot render in the (DB-free, web) previewer. These previews render the same
/// confirm-dialog content via [AdaptiveDialogWidget] — exactly what the dialog
/// delegates its visuals to — fed the dialog's real localized strings, so the
/// 'Delete note' title and Delete/Cancel buttons render without a live database.

/// Wraps preview content in a localized [MaterialApp] + [Scaffold] so
/// `Localization.of(context)` and Material widgets resolve, mirroring the app.
Widget _previewHarness(WidgetBuilder builder) => MaterialApp(
  debugShowCheckedModeBanner: false,
  localizationsDelegates: const [
    Localization.delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ],
  supportedLocales: Localization.delegate.supportedLocales,
  home: Scaffold(body: Builder(builder: builder)),
);

/// Idle confirm dialog: enabled Delete/Cancel buttons.
@Preview(name: 'Note deletion · confirm', size: Size(380, 260))
Widget noteDeletionConfirmPreview() => _previewHarness((context) {
  final l10n = Localization.of(context);
  return AdaptiveDialogWidget(
    title: l10n.noteDeletionTitle,
    content: l10n.noteDeletionConfirm,
    onConfirm: (_) {},
  );
});

/// In-flight state: dialog locked, confirm button shows a spinner.
@Preview(name: 'Note deletion · deleting', size: Size(380, 260))
Widget noteDeletionInProgressPreview() => _previewHarness((context) {
  final l10n = Localization.of(context);
  return AdaptiveDialogWidget(
    title: l10n.noteDeletionTitle,
    content: l10n.noteDeletionConfirm,
    inProgress: true,
    onConfirm: (_) {},
  );
});
