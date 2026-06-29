import 'package:control/control.dart';
import 'package:flutter/material.dart';

import '../../../common/localization/generated/l10n.dart';
import '../../../common/model/app_locale.dart';
import '../../../common/widget/error_state_widget.dart';
import '../../../common/widget/loading_widget.dart';
import '../controller/settings_controller.dart';
import 'settings_config_widget.dart';

/// Settings body shared by the mobile and desktop screens: a Theme section and a
/// Language section. Rebuilds on every [SettingsState] change and maps each
/// variant to a body.
class SettingsSectionsView extends StatelessWidget {
  const SettingsSectionsView({super.key});

  @override
  Widget build(BuildContext context) {
    final scope = SettingsScope.of(context);
    return StateConsumer<SettingsController, SettingsState>(
      controller: scope.settingsController,
      builder: (context, state, _) => switch (state) {
        Settings$IdleState() ||
        Settings$InProgressState() => const LoadingWidget(),
        Settings$ErrorState(:final error) => ErrorStateWidget(
          error: error,
          onRetry: scope.settingsController.watch,
        ),
        Settings$CompletedState(:final themeMode, :final locale) => ListView(
          padding: const EdgeInsets.symmetric(vertical: 8),
          children: [
            _ThemeSection(
              current: themeMode,
              onChanged: scope.settingsController.setThemeMode,
            ),
            const Divider(height: 1),
            _LanguageSection(
              current: locale,
              onChanged: scope.settingsController.setLocale,
            ),
          ],
        ),
      },
    );
  }
}

/// Theme-mode options (System / Light / Dark) with the active one checked.
class _ThemeSection extends StatelessWidget {
  const _ThemeSection({required this.current, required this.onChanged});

  final ThemeMode current;
  final ValueChanged<ThemeMode> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = Localization.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionHeader(l10n.themeLabel),
        for (final (mode, label) in <(ThemeMode, String)>[
          (ThemeMode.system, l10n.themeSystem),
          (ThemeMode.light, l10n.themeLight),
          (ThemeMode.dark, l10n.themeDark),
        ])
          _OptionTile(
            label: label,
            selected: mode == current,
            onTap: () => onChanged(mode),
          ),
      ],
    );
  }
}

/// Language options (System / English / Russian) with the active one checked.
class _LanguageSection extends StatelessWidget {
  const _LanguageSection({required this.current, required this.onChanged});

  final AppLocale current;
  final ValueChanged<AppLocale> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = Localization.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionHeader(l10n.languageLabel),
        for (final (locale, label) in <(AppLocale, String)>[
          (AppLocale.system, l10n.languageSystem),
          (AppLocale.en, l10n.languageEnglish),
          (AppLocale.ru, l10n.languageRussian),
        ])
          _OptionTile(
            label: label,
            selected: locale == current,
            onTap: () => onChanged(locale),
          ),
      ],
    );
  }
}

/// Uppercase, primary-coloured section label.
class _SectionHeader extends StatelessWidget {
  const _SectionHeader(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(
        title.toUpperCase(),
        style: theme.textTheme.labelMedium?.copyWith(
          color: theme.colorScheme.primary,
        ),
      ),
    );
  }
}

/// A single selectable option row; shows a check on the [selected] one.
class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListTile(
      title: Text(label),
      trailing: selected
          ? Icon(Icons.check, color: theme.colorScheme.primary)
          : null,
      onTap: onTap,
    );
  }
}
