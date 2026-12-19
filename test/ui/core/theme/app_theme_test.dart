import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/app_palette.dart';
import 'package:hangman/ui/core/theme/app_spacing.dart';
import 'package:hangman/ui/core/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  final themes = [
    (AppTheme.light(), AppPalette.light),
    (AppTheme.dark(), AppPalette.dark),
  ];

  test('light and dark themes carry their palette and the Fredoka font', () {
    final light = AppTheme.light();
    final dark = AppTheme.dark();

    expect(light.brightness, Brightness.light);
    expect(dark.brightness, Brightness.dark);
    expect(light.extension<AppPalette>(), AppPalette.light);
    expect(dark.extension<AppPalette>(), AppPalette.dark);
    expect(light.textTheme.bodyLarge!.fontFamily, 'Fredoka');
    expect(light.scaffoldBackgroundColor, AppPalette.light.background);
    expect(dark.scaffoldBackgroundColor, AppPalette.dark.background);
  });

  test('the colour scheme leads with the accent', () {
    for (final (theme, palette) in themes) {
      expect(theme.colorScheme.primary, palette.accent);
      expect(theme.colorScheme.onPrimary, palette.onAccent);
      expect(theme.colorScheme.surface, palette.surface);
      expect(theme.colorScheme.onSurface, palette.ink);
    }
  });

  test('chunky titles: a 56 display and a 44 one for short windows', () {
    final text = AppTheme.light().textTheme;
    expect(text.displayMedium!.fontSize, 56);
    expect(text.displayMedium!.fontWeight, FontWeight.w700);
    expect(text.displaySmall!.fontSize, 44);
    expect(text.displaySmall!.fontWeight, FontWeight.w700);
    expect(text.headlineMedium!.fontSize, 32);
  });

  test('filled buttons are blocks: 3 px outline, radius 20, 64 tall', () {
    for (final (theme, palette) in themes) {
      final style = theme.filledButtonTheme.style!;
      expect(style.minimumSize!.resolve({})!.height, AppSpacing.buttonHeight);
      expect(style.backgroundColor!.resolve({}), palette.accent);
      expect(style.foregroundColor!.resolve({}), palette.onAccent);
      expect(
        style.side!.resolve({}),
        BorderSide(color: palette.outline, width: AppSpacing.outlineWidth),
      );
      final shape = style.shape!.resolve({})! as RoundedRectangleBorder;
      expect(
        shape.borderRadius,
        BorderRadius.circular(AppSpacing.radiusButton),
      );
    }
  });

  test('controls have a 3 px outline that turns into the focus ring', () {
    for (final (_, palette) in themes) {
      final side = AppTheme.controlSide(palette);
      expect(
        side.resolve({}),
        BorderSide(color: palette.outline, width: AppSpacing.outlineWidth),
      );
      expect(
        side.resolve({WidgetState.focused}),
        BorderSide(color: palette.focusRing, width: AppSpacing.outlineWidth),
      );
    }
  });

  test('the language selector marks the choice with the accent', () {
    for (final (theme, palette) in themes) {
      final style = theme.segmentedButtonTheme.style!;
      expect(
        style.backgroundColor!.resolve({WidgetState.selected}),
        palette.accent,
      );
      expect(
        style.foregroundColor!.resolve({WidgetState.selected}),
        palette.onAccent,
      );
      expect(style.backgroundColor!.resolve({}), palette.surface);
      // The group resolves one border for all its options, selected or not.
      expect(
        style.side!.resolve({WidgetState.selected}),
        BorderSide(color: palette.outline, width: AppSpacing.outlineWidth),
      );
      expect(
        style.side!.resolve({WidgetState.selected, WidgetState.focused}),
        BorderSide(color: palette.focusRing, width: AppSpacing.outlineWidth),
      );
    }
  });

  test('text fields are filled blocks that show focus and errors', () {
    for (final (theme, palette) in themes) {
      final input = theme.inputDecorationTheme;
      expect(input.filled, isTrue);
      expect(input.fillColor, palette.surface);
      final enabled = input.enabledBorder! as OutlineInputBorder;
      final focused = input.focusedBorder! as OutlineInputBorder;
      final error = input.errorBorder! as OutlineInputBorder;
      expect(enabled.borderSide.color, palette.outline);
      expect(enabled.borderSide.width, AppSpacing.outlineWidth);
      expect(focused.borderSide.color, palette.focusRing);
      expect(error.borderSide.color, palette.error);
      expect(
        enabled.borderRadius,
        BorderRadius.circular(AppSpacing.radiusControl),
      );
    }
  });
}
