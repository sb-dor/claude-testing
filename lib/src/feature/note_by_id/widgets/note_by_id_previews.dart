import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import '../../../common/localization/generated/l10n.dart';
import '../../../common/widget/error_state_widget.dart';
import '../../../common/widget/loading_widget.dart';

/// Widget previews for the by-id edit loader's visual states.
///
/// The real `NoteByIdEditLoaderWidget` reads its state from a live
/// [StateConsumer] wired to a controller + database, which the previewer cannot
/// supply offline. These previews instead render the exact `AlertDialog` bodies
/// the loader's `switch` produces for each state, so the loading spinner and the
/// error+retry panel can be inspected without a controller or DB.

/// Wraps [child] in the same localized [MaterialApp] the app provides, so
/// widgets that read `Localization.of(context)` (e.g. [ErrorStateWidget])
/// resolve their strings.
Widget _localizedDialog(Widget child) => MaterialApp(
  debugShowCheckedModeBanner: false,
  localizationsDelegates: const [
    Localization.delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ],
  supportedLocales: Localization.delegate.supportedLocales,
  home: Scaffold(
    body: Center(child: AlertDialog(content: child)),
  ),
);

/// idle / inProgress / completed → the fixed-height spinner body.
@Preview(name: 'NoteById loader · loading')
Widget noteByIdLoadingPreview() =>
    _localizedDialog(const SizedBox(height: 80, child: LoadingWidget()));

/// error → the message + "Try again" retry affordance.
@Preview(name: 'NoteById loader · error + retry')
Widget noteByIdErrorPreview() => _localizedDialog(
  ErrorStateWidget(error: Exception('Note not found'), onRetry: _noop),
);

/// Public, const callback so the preview's `onRetry` satisfies codegen.
void _noop() {}
