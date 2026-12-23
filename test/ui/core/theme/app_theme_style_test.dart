import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/l10n/generated/app_localizations_en.dart';
import 'package:hangman/l10n/generated/app_localizations_es.dart';
import 'package:hangman/ui/core/theme/app_palette.dart';
import 'package:hangman/ui/core/theme/app_theme_style.dart';

void main() {
  test('the styles to pick from, Cómic the sixth', () {
    expect(AppThemeStyle.all, [
      AppThemeStyle.blocks,
      AppThemeStyle.chalk,
      AppThemeStyle.pixel,
      AppThemeStyle.clay,
      AppThemeStyle.reef,
      AppThemeStyle.comic,
      AppThemeStyle.jungle,
      AppThemeStyle.polar,
      AppThemeStyle.circus,
    ]);
  });

  test('Polo Norte builds its themes and is named in both languages', () {
    const style = AppThemeStyle.polar;
    expect(style.light().extension<AppPalette>(), AppPalette.polarLight);
    expect(style.dark().extension<AppPalette>(), AppPalette.polarDark);
    expect(style.label(AppLocalizationsEs()), 'Polo Norte');
    expect(style.label(AppLocalizationsEn()), 'North Pole');
  });

  test('Circo builds its themes and is named in both languages', () {
    const style = AppThemeStyle.circus;
    expect(style.light().extension<AppPalette>(), AppPalette.circusLight);
    expect(style.dark().extension<AppPalette>(), AppPalette.circusDark);
    expect(style.label(AppLocalizationsEs()), 'Circo');
    expect(style.label(AppLocalizationsEn()), 'Circus');
  });

  test('Selva builds its themes and is named in both languages', () {
    const style = AppThemeStyle.jungle;
    expect(style.light().extension<AppPalette>(), AppPalette.jungleLight);
    expect(style.dark().extension<AppPalette>(), AppPalette.jungleDark);
    expect(style.label(AppLocalizationsEs()), 'Selva');
    expect(style.label(AppLocalizationsEn()), 'Jungle');
  });

  test('Cómic builds its themes and is named in both languages', () {
    const style = AppThemeStyle.comic;
    expect(style.light().extension<AppPalette>(), AppPalette.comicLight);
    expect(style.dark().extension<AppPalette>(), AppPalette.comicDark);
    expect(style.label(AppLocalizationsEs()), 'Cómic');
    expect(style.label(AppLocalizationsEn()), 'Comic');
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
}
