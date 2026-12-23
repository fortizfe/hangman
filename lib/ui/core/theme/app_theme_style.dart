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

  static const comic = AppThemeStyle(
    label: _comicLabel,
    light: AppTheme.comicLight,
    dark: AppTheme.comicDark,
  );

  static const jungle = AppThemeStyle(
    label: _jungleLabel,
    light: AppTheme.jungleLight,
    dark: AppTheme.jungleDark,
  );

  static const polar = AppThemeStyle(
    label: _polarLabel,
    light: AppTheme.polarLight,
    dark: AppTheme.polarDark,
  );

  static const circus = AppThemeStyle(
    label: _circusLabel,
    light: AppTheme.circusLight,
    dark: AppTheme.circusDark,
  );

  static const all = [
    blocks,
    chalk,
    pixel,
    clay,
    reef,
    comic,
    jungle,
    polar,
    circus,
  ];

  static String _blocksLabel(AppLocalizations l10n) => l10n.themeBlocks;

  static String _chalkLabel(AppLocalizations l10n) => l10n.themeChalk;

  static String _pixelLabel(AppLocalizations l10n) => l10n.themePixel;

  static String _circusLabel(AppLocalizations l10n) => l10n.themeCircus;

  static String _clayLabel(AppLocalizations l10n) => l10n.themeClay;

  static String _comicLabel(AppLocalizations l10n) => l10n.themeComic;

  static String _jungleLabel(AppLocalizations l10n) => l10n.themeJungle;

  static String _polarLabel(AppLocalizations l10n) => l10n.themePolar;

  static String _reefLabel(AppLocalizations l10n) => l10n.themeReef;
}
