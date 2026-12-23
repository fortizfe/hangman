import 'package:material_ui/material_ui.dart';

import '../../../l10n/generated/app_localizations.dart';
import 'app_theme.dart';

/// A theme the player can pick: its name and its light and dark [ThemeData].
/// [all] is the list the theme picker shows: adding a theme is declaring
/// another constant here and putting it in [all].
class AppThemeStyle {
  const AppThemeStyle({
    required this.label,
    required this.light,
    required this.dark,
  });

  final String Function(AppLocalizations l10n) label;
  final ThemeData Function() light;
  final ThemeData Function() dark;

  static const blocks = AppThemeStyle(
    label: _blocksLabel,
    light: AppTheme.light,
    dark: AppTheme.dark,
  );

  static const paper = AppThemeStyle(
    label: _paperLabel,
    light: AppTheme.paperLight,
    dark: AppTheme.paperDark,
  );

  static const glass = AppThemeStyle(
    label: _glassLabel,
    light: AppTheme.glassLight,
    dark: AppTheme.glassDark,
  );

  static const constellation = AppThemeStyle(
    label: _constellationLabel,
    light: AppTheme.constellationLight,
    dark: AppTheme.constellationDark,
  );

  static const chalk = AppThemeStyle(
    label: _chalkLabel,
    light: AppTheme.chalkLight,
    dark: AppTheme.chalkDark,
  );

  static const pixel = AppThemeStyle(
    label: _pixelLabel,
    light: AppTheme.pixelLight,
    dark: AppTheme.pixelDark,
  );

  static const clay = AppThemeStyle(
    label: _clayLabel,
    light: AppTheme.clayLight,
    dark: AppTheme.clayDark,
  );

  static const reef = AppThemeStyle(
    label: _reefLabel,
    light: AppTheme.reefLight,
    dark: AppTheme.reefDark,
  );

  static const all = [
    blocks,
    paper,
    glass,
    constellation,
    chalk,
    pixel,
    clay,
    reef,
  ];

  static String _blocksLabel(AppLocalizations l10n) => l10n.themeBlocks;

  static String _paperLabel(AppLocalizations l10n) => l10n.themePaper;

  static String _glassLabel(AppLocalizations l10n) => l10n.themeGlass;

  static String _constellationLabel(AppLocalizations l10n) =>
      l10n.themeConstellation;

  static String _chalkLabel(AppLocalizations l10n) => l10n.themeChalk;

  static String _pixelLabel(AppLocalizations l10n) => l10n.themePixel;

  static String _clayLabel(AppLocalizations l10n) => l10n.themeClay;

  static String _reefLabel(AppLocalizations l10n) => l10n.themeReef;
}
