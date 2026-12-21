import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/l10n/generated/app_localizations_en.dart';
import 'package:hangman/l10n/generated/app_localizations_es.dart';
import 'package:hangman/ui/core/theme/app_palette.dart';
import 'package:hangman/ui/core/theme/app_theme_style.dart';

void main() {
  test('Bloques is the only style for now', () {
    expect(AppThemeStyle.all, [AppThemeStyle.blocks]);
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
