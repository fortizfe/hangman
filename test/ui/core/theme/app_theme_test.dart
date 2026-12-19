import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/app_palette.dart';
import 'package:hangman/ui/core/theme/app_spacing.dart';
import 'package:hangman/ui/core/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  test('light and dark themes carry their palette and the Fredoka font', () {
    final light = AppTheme.light();
    final dark = AppTheme.dark();

    expect(light.brightness, Brightness.light);
    expect(dark.brightness, Brightness.dark);
    expect(light.extension<AppPalette>(), AppPalette.light);
    expect(dark.extension<AppPalette>(), AppPalette.dark);
    expect(light.textTheme.bodyLarge!.fontFamily, 'Fredoka');
    expect(light.scaffoldBackgroundColor, AppPalette.light.background);
  });

  test('text fields are rounded, filled and show focus and errors', () {
    for (final (theme, palette) in [
      (AppTheme.light(), AppPalette.light),
      (AppTheme.dark(), AppPalette.dark),
    ]) {
      final input = theme.inputDecorationTheme;
      expect(input.filled, isTrue);
      expect(input.fillColor, palette.surface);
      final enabled = input.enabledBorder! as OutlineInputBorder;
      final focused = input.focusedBorder! as OutlineInputBorder;
      final error = input.errorBorder! as OutlineInputBorder;
      expect(enabled.borderSide.color, palette.ink);
      expect(focused.borderSide.color, palette.focusRing);
      expect(focused.borderSide.width, greaterThan(enabled.borderSide.width));
      expect(error.borderSide.color, palette.error);
      expect(
        enabled.borderRadius,
        BorderRadius.circular(AppSpacing.radiusControl),
      );
    }
  });
}
