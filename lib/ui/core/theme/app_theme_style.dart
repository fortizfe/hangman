import 'package:material_ui/material_ui.dart';

import '../../../l10n/generated/app_localizations.dart';
import 'app_theme.dart';

/// A theme the player can pick: its name and its light and dark [ThemeData].
/// [all] is the list the theme picker shows: adding a theme is declaring
/// another constant here and putting it in [all].
class AppThemeStyle {
  const AppThemeStyle({
    required this.id,
    required this.label,
    required this.light,
    required this.dark,
  });

  final String id;
  final String Function(AppLocalizations l10n) label;
  final ThemeData Function() light;
  final ThemeData Function() dark;

  static const blocks = AppThemeStyle(
    id: 'blocks',
    label: _blocksLabel,
    light: AppTheme.light,
    dark: AppTheme.dark,
  );

  static const all = [blocks];

  static String _blocksLabel(AppLocalizations l10n) => l10n.themeBlocks;
}
