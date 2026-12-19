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

  test('hairline is the ink at 16 %, for quiet borders', () {
    for (final palette in [AppPalette.light, AppPalette.dark]) {
      expect(palette.hairline, palette.ink.withValues(alpha: 0.16));
    }
  });

  test('type scale has a 32 headline for the word and a 56 display', () {
    final text = AppTheme.light().textTheme;
    expect(text.headlineMedium!.fontSize, 32);
    expect(text.displayMedium!.fontSize, 56);
    expect(text.displayMedium!.fontWeight, FontWeight.w600);
  });

  test('the language selector marks the choice in pink with a hairline', () {
    for (final (theme, palette) in [
      (AppTheme.light(), AppPalette.light),
      (AppTheme.dark(), AppPalette.dark),
    ]) {
      final style = theme.segmentedButtonTheme.style!;
      expect(
        style.backgroundColor!.resolve({WidgetState.selected}),
        palette.pink,
      );
      expect(style.backgroundColor!.resolve({}), palette.surface);
      expect(style.side!.resolve({}), BorderSide(color: palette.hairline));
      expect(
        style.side!.resolve({WidgetState.focused}),
        BorderSide(color: palette.focusRing, width: 3),
      );
    }
  });

  test('a selector keeps its hairline while an option is selected', () {
    // SegmentedButton resolves its outer border once for the whole group,
    // and the group is "selected" whenever any option is.
    for (final (theme, palette) in [
      (AppTheme.light(), AppPalette.light),
      (AppTheme.dark(), AppPalette.dark),
    ]) {
      final side = theme.segmentedButtonTheme.style!.side!;
      expect(
        side.resolve({WidgetState.selected}),
        BorderSide(color: palette.hairline),
      );
      expect(
        side.resolve({WidgetState.selected, WidgetState.focused}),
        BorderSide(color: palette.focusRing, width: 3),
      );
    }
  });
}
