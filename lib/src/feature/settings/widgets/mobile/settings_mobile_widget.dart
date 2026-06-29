import 'package:flutter/material.dart';

import '../../../../common/localization/generated/l10n.dart';
import '../settings_sections_view.dart';

/// Mobile settings screen: app bar + the full-width sections list.
class SettingsMobileWidget extends StatelessWidget {
  const SettingsMobileWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = Localization.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: const SettingsSectionsView(),
    );
  }
}
