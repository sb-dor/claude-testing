import 'package:flutter/material.dart';

import '../../../../common/localization/generated/l10n.dart';
import '../settings_sections_view.dart';

/// Desktop settings screen: same sections, centered and width-constrained.
class SettingsDesktopWidget extends StatelessWidget {
  const SettingsDesktopWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = Localization.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: const SettingsSectionsView(),
        ),
      ),
    );
  }
}
