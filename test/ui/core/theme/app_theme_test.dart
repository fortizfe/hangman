import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/app_palette.dart';
import 'package:hangman/ui/core/theme/app_shape.dart';
import 'package:hangman/ui/core/theme/app_spacing.dart';
import 'package:hangman/ui/core/theme/app_theme.dart';
import 'package:hangman/ui/core/theme/chalk_drawing_palette.dart';
import 'package:hangman/ui/core/theme/constellation_drawing_palette.dart';
import 'package:hangman/ui/core/theme/glass_drawing_palette.dart';
import 'package:hangman/ui/core/theme/paper_drawing_palette.dart';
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
      final side = AppTheme.controlSide(palette, AppShape.blocks);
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

  test('dialogs leave the block to BlockPanel: no fill, no elevation', () {
    for (final (theme, _) in themes) {
      expect(theme.dialogTheme.backgroundColor, Colors.transparent);
      expect(theme.dialogTheme.elevation, 0);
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

  group('Papel', () {
    final paper = [
      (AppTheme.paperLight(), AppPalette.paperLight, Brightness.light),
      (AppTheme.paperDark(), AppPalette.paperDark, Brightness.dark),
    ];

    test('carry their palette, shape, drawing colours and Baloo 2', () {
      final light = AppTheme.paperLight();
      final dark = AppTheme.paperDark();

      for (final (theme, palette, brightness) in paper) {
        expect(theme.brightness, brightness);
        expect(theme.extension<AppPalette>(), palette);
        expect(theme.extension<AppShape>(), AppShape.paper);
        expect(theme.textTheme.bodyLarge!.fontFamily, 'Baloo 2');
        expect(theme.scaffoldBackgroundColor, palette.background);
        expect(theme.colorScheme.primary, palette.accent);
      }
      expect(light.extension<PaperDrawingPalette>(), PaperDrawingPalette.light);
      expect(dark.extension<PaperDrawingPalette>(), PaperDrawingPalette.dark);
    });

    test('Bloques themes carry no paper drawing colours', () {
      expect(AppTheme.light().extension<PaperDrawingPalette>(), isNull);
      expect(AppTheme.dark().extension<PaperDrawingPalette>(), isNull);
    });

    test('same sizes as Bloques, titles one weight heavier', () {
      final text = AppTheme.paperLight().textTheme;
      final blocks = AppTheme.light().textTheme;

      expect(text.displayMedium!.fontSize, blocks.displayMedium!.fontSize);
      expect(text.displaySmall!.fontSize, blocks.displaySmall!.fontSize);
      expect(text.headlineMedium!.fontSize, blocks.headlineMedium!.fontSize);
      expect(text.displayMedium!.fontWeight, FontWeight.w800);
      expect(text.displaySmall!.fontWeight, FontWeight.w800);
      expect(text.bodyLarge!.fontWeight, FontWeight.w400);
    });

    test('buttons: 2 px outline, radius 20, still 64 tall', () {
      for (final (theme, palette, _) in paper) {
        final style = theme.filledButtonTheme.style!;
        expect(style.minimumSize!.resolve({})!.height, AppSpacing.buttonHeight);
        expect(
          style.side!.resolve({}),
          BorderSide(color: palette.outline, width: 2),
        );
        final shape = style.shape!.resolve({})! as RoundedRectangleBorder;
        expect(shape.borderRadius, BorderRadius.circular(20));
      }
    });

    test('text fields: 2 px outline and radius 12', () {
      for (final (theme, palette, _) in paper) {
        final enabled =
            theme.inputDecorationTheme.enabledBorder! as OutlineInputBorder;
        expect(enabled.borderSide.color, palette.outline);
        expect(enabled.borderSide.width, 2);
        expect(enabled.borderRadius, BorderRadius.circular(12));
      }
    });
  });

  group('Cristal', () {
    final glass = [
      (AppTheme.glassLight(), AppPalette.glassLight, Brightness.light),
      (AppTheme.glassDark(), AppPalette.glassDark, Brightness.dark),
    ];

    test('carry their palette, shape, drawing colours and Nunito', () {
      for (final (theme, palette, brightness) in glass) {
        expect(theme.brightness, brightness);
        expect(theme.extension<AppPalette>(), palette);
        expect(theme.extension<AppShape>(), AppShape.glass);
        expect(theme.textTheme.bodyLarge!.fontFamily, 'Nunito');
        expect(theme.textTheme.displayMedium!.fontWeight, FontWeight.w900);
        expect(theme.scaffoldBackgroundColor, palette.background);
        // Material surfaces (menus, tooltips) must not be see-through.
        expect(theme.colorScheme.surface, palette.solidSurface);
        expect(theme.extension<PaperDrawingPalette>(), isNull);
      }
      expect(
        AppTheme.glassLight().extension<GlassDrawingPalette>(),
        GlassDrawingPalette.light,
      );
      expect(
        AppTheme.glassDark().extension<GlassDrawingPalette>(),
        GlassDrawingPalette.dark,
      );
      expect(AppTheme.light().extension<GlassDrawingPalette>(), isNull);
      expect(AppTheme.paperLight().extension<GlassDrawingPalette>(), isNull);
    });

    test('body text is heavier: thin Nunito washes out when small', () {
      for (final (theme, _, _) in glass) {
        for (final style in [
          theme.textTheme.bodyLarge!,
          theme.textTheme.bodyMedium!,
          theme.inputDecorationTheme.floatingLabelStyle!,
        ]) {
          expect(style.fontWeight, FontWeight.w600);
          expect(style.fontVariations, [const FontVariation.weight(600)]);
        }
      }
      expect(
        AppTheme.light().textTheme.bodyMedium!.fontWeight,
        FontWeight.w400,
      );
    });

    test('a focused text field is at least 2 px, however thin the outline', () {
      for (final (theme, _, _) in glass) {
        final input = theme.inputDecorationTheme;
        for (final border in [input.focusedBorder, input.focusedErrorBorder]) {
          expect((border! as OutlineInputBorder).borderSide.width, 2);
        }
        expect(
          (input.enabledBorder! as OutlineInputBorder).borderSide.width,
          1.5,
        );
      }
    });

    test('buttons are pills with a thin outline', () {
      for (final (theme, palette, _) in glass) {
        final style = theme.filledButtonTheme.style!;
        expect(
          style.side!.resolve({}),
          BorderSide(color: palette.outline, width: 1.5),
        );
        final shape = style.shape!.resolve({})! as RoundedRectangleBorder;
        expect(shape.borderRadius, BorderRadius.circular(32));
      }
    });
  });

  group('Constelación', () {
    for (final (theme, palette, drawing, brightness) in [
      (
        AppTheme.constellationLight(),
        AppPalette.constellationLight,
        ConstellationDrawingPalette.light,
        Brightness.light,
      ),
      (
        AppTheme.constellationDark(),
        AppPalette.constellationDark,
        ConstellationDrawingPalette.dark,
        Brightness.dark,
      ),
    ]) {
      test(
        '${brightness.name}: palette, shape, drawing colours and Lexend',
        () {
          expect(theme.brightness, brightness);
          expect(theme.extension<AppPalette>(), palette);
          expect(theme.extension<AppShape>(), AppShape.constellation);
          expect(theme.extension<ConstellationDrawingPalette>(), drawing);
          expect(theme.extension<GlassDrawingPalette>(), isNull);
          expect(theme.extension<PaperDrawingPalette>(), isNull);
          expect(theme.textTheme.bodyLarge!.fontFamily, 'Lexend');
          expect(theme.textTheme.displayMedium!.fontWeight, FontWeight.w600);
          expect(theme.colorScheme.surface, palette.solidSurface);
        },
      );
    }
  });

  group('Pizarra', () {
    for (final (name, theme, palette, drawing) in [
      (
        'light',
        AppTheme.chalkLight(),
        AppPalette.chalkLight,
        ChalkDrawingPalette.light,
      ),
      (
        'dark',
        AppTheme.chalkDark(),
        AppPalette.chalkDark,
        ChalkDrawingPalette.dark,
      ),
    ]) {
      test('$name: palette, shape, drawing colours and Playpen Sans', () {
        expect(theme.extension<AppPalette>(), palette);
        expect(theme.extension<AppShape>(), AppShape.chalk);
        expect(theme.extension<ChalkDrawingPalette>(), drawing);
        expect(theme.scaffoldBackgroundColor, palette.background);
        expect(theme.textTheme.bodyLarge!.fontFamily, 'Playpen Sans');
        expect(theme.textTheme.bodyLarge!.fontWeight, FontWeight.w600);
        expect(theme.textTheme.displayMedium!.fontWeight, FontWeight.w800);
      });
    }

    // OutlineInputBorder only paints circular corners.
    test('text field corners are round, and still uneven', () {
      final border =
          AppTheme.chalkLight().inputDecorationTheme.enabledBorder!
              as OutlineInputBorder;
      final corners = border.borderRadius;

      for (final corner in [
        corners.topLeft,
        corners.topRight,
        corners.bottomLeft,
        corners.bottomRight,
      ]) {
        expect(corner.x, corner.y);
      }
      expect(corners.topLeft, isNot(corners.bottomRight));
    });
  });
}
