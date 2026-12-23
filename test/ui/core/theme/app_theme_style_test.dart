import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/l10n/generated/app_localizations_en.dart';
import 'package:hangman/l10n/generated/app_localizations_es.dart';
import 'package:hangman/ui/core/theme/app_palette.dart';
import 'package:hangman/ui/core/theme/app_theme_style.dart';

void main() {
  test('the styles to pick from, Arrecife the eighth', () {
    expect(AppThemeStyle.all, [
      AppThemeStyle.blocks,
      AppThemeStyle.paper,
      AppThemeStyle.glass,
      AppThemeStyle.constellation,
      AppThemeStyle.chalk,
      AppThemeStyle.pixel,
      AppThemeStyle.clay,
      AppThemeStyle.reef,
    ]);
  });

  test('Arrecife builds its themes and is named in both languages', () {
    const style = AppThemeStyle.reef;
    expect(style.light().extension<AppPalette>(), AppPalette.reefLight);
    expect(style.dark().extension<AppPalette>(), AppPalette.reefDark);
    expect(style.label(AppLocalizationsEs()), 'Arrecife');
    expect(style.label(AppLocalizationsEn()), 'Reef');
  });

  test('Plastilina builds its themes and is named in both languages', () {
    const style = AppThemeStyle.clay;
    expect(style.light().extension<AppPalette>(), AppPalette.clayLight);
    expect(style.dark().extension<AppPalette>(), AppPalette.clayDark);
    expect(style.label(AppLocalizationsEs()), 'Plastilina');
    expect(style.label(AppLocalizationsEn()), 'Clay');
  });

  test('Píxel builds its themes and is named in both languages', () {
    const style = AppThemeStyle.pixel;
    expect(style.light().extension<AppPalette>(), AppPalette.pixelLight);
    expect(style.dark().extension<AppPalette>(), AppPalette.pixelDark);
    expect(style.label(AppLocalizationsEs()), 'Píxel');
    expect(style.label(AppLocalizationsEn()), 'Pixel');
  });

  test('Pizarra builds its themes and is named in both languages', () {
    const style = AppThemeStyle.chalk;
    expect(style.light().extension<AppPalette>(), AppPalette.chalkLight);
    expect(style.dark().extension<AppPalette>(), AppPalette.chalkDark);
    expect(style.label(AppLocalizationsEs()), 'Pizarra');
    expect(style.label(AppLocalizationsEn()), 'Chalkboard');
  });

  test('Constelación builds its themes and is named in both languages', () {
    const style = AppThemeStyle.constellation;
    expect(
      style.light().extension<AppPalette>(),
      AppPalette.constellationLight,
    );
    expect(style.dark().extension<AppPalette>(), AppPalette.constellationDark);
    expect(style.label(AppLocalizationsEs()), 'Constelación');
    expect(style.label(AppLocalizationsEn()), 'Constellation');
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
