import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/l10n/generated/app_localizations_en.dart';
import 'package:hangman/l10n/generated/app_localizations_es.dart';
import 'package:hangman/ui/core/theme/app_palette.dart';
import 'package:hangman/ui/core/theme/app_theme_style.dart';

void main() {
  test('the styles to pick from: Bloques, Papel and Cristal', () {
    expect(AppThemeStyle.all, [
      AppThemeStyle.blocks,
      AppThemeStyle.paper,
      AppThemeStyle.glass,
    ]);
  });

  test('Cristal builds its themes and is named in both languages', () {
    expect(
      AppThemeStyle.glass.light().extension<AppPalette>(),
      AppPalette.glassLight,
    );
    expect(
      AppThemeStyle.glass.dark().extension<AppPalette>(),
      AppPalette.glassDark,
    );
    expect(AppThemeStyle.glass.label(AppLocalizationsEs()), 'Cristal');
    expect(AppThemeStyle.glass.label(AppLocalizationsEn()), 'Glass');
  });

  test('Bloques builds the light and dark Bloques themes', () {
    expect(
      AppThemeStyle.blocks.light().extension<AppPalette>(),
      AppPalette.light,
    );
    expect(
      AppThemeStyle.blocks.dark().extension<AppPalette>(),
      AppPalette.dark,
    );
  });

  test('Bloques is named in both languages', () {
    expect(AppThemeStyle.blocks.label(AppLocalizationsEs()), 'Bloques');
    expect(AppThemeStyle.blocks.label(AppLocalizationsEn()), 'Blocks');
  });

  test('Papel builds the light and dark Papel themes', () {
    expect(
      AppThemeStyle.paper.light().extension<AppPalette>(),
      AppPalette.paperLight,
    );
    expect(
      AppThemeStyle.paper.dark().extension<AppPalette>(),
      AppPalette.paperDark,
    );
  });

  test('Papel is named in both languages', () {
    expect(AppThemeStyle.paper.label(AppLocalizationsEs()), 'Papel');
    expect(AppThemeStyle.paper.label(AppLocalizationsEn()), 'Paper');
  });
}
