import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'app_palette.dart';
import 'app_shape.dart';
import 'app_spacing.dart';
import 'chalk_drawing_palette.dart';
import 'circus_drawing_palette.dart';
import 'clay_drawing_palette.dart';
import 'comic_drawing_palette.dart';
import 'jungle_drawing_palette.dart';
import 'pixel_drawing_palette.dart';
import 'polar_drawing_palette.dart';
import 'reef_drawing_palette.dart';
import 'snow_cap_painter.dart';

/// Builds the light and dark [ThemeData] of Bloques (Fredoka, chunky blocks),
/// of Pizarra (Playpen Sans, hand-drawn pieces), of Píxel (Jersey 10, notched
/// blocks), of Plastilina (Sniglet, soft glossy pieces), of Arrecife
/// (Quicksand, bubbles), of Cómic (Comic Neue, inked panels), of Selva
/// (Chewy, leaves), of Polo Norte (Baloo 2, snowy blocks) and of Circo
/// (Lilita One, a tent).
abstract final class AppTheme {
  static const fontFamily = 'Fredoka';
  static const chalkFontFamily = 'Playpen Sans';
  static const pixelFontFamily = 'Jersey 10';
  static const clayFontFamily = 'Sniglet';
  static const reefFontFamily = 'Quicksand';
  static const comicFontFamily = 'Comic Neue';
  static const jungleFontFamily = 'Chewy';
  static const polarFontFamily = 'Baloo 2';
  static const circusFontFamily = 'Lilita One';

  static ThemeData light() => _build(
    AppPalette.light,
    Brightness.light,
    shape: AppShape.blocks,
    family: fontFamily,
    titleWeight: FontWeight.w700,
  );

  static ThemeData dark() => _build(
    AppPalette.dark,
    Brightness.dark,
    shape: AppShape.blocks,
    family: fontFamily,
    titleWeight: FontWeight.w700,
  );

  static ThemeData chalkLight() => _build(
    AppPalette.chalkLight,
    Brightness.light,
    shape: AppShape.chalk,
    family: chalkFontFamily,
    titleWeight: FontWeight.w800,
    bodyWeight: _chalkBodyWeight,
    drawing: ChalkDrawingPalette.light,
  );

  static ThemeData chalkDark() => _build(
    AppPalette.chalkDark,
    Brightness.dark,
    shape: AppShape.chalk,
    family: chalkFontFamily,
    titleWeight: FontWeight.w800,
    bodyWeight: _chalkBodyWeight,
    drawing: ChalkDrawingPalette.dark,
  );

  static ThemeData pixelLight() => _build(
    AppPalette.pixelLight,
    Brightness.light,
    shape: AppShape.pixel,
    family: pixelFontFamily,
    titleWeight: FontWeight.w400,
    fontScale: _pixelFontScale,
    uiWeight: FontWeight.w400,
    drawing: PixelDrawingPalette.light,
  );

  static ThemeData pixelDark() => _build(
    AppPalette.pixelDark,
    Brightness.dark,
    shape: AppShape.pixel,
    family: pixelFontFamily,
    titleWeight: FontWeight.w400,
    fontScale: _pixelFontScale,
    uiWeight: FontWeight.w400,
    drawing: PixelDrawingPalette.dark,
  );

  static ThemeData clayLight() => _build(
    AppPalette.clayLight,
    Brightness.light,
    shape: AppShape.clay,
    family: clayFontFamily,
    titleWeight: FontWeight.w800,
    // Heavy Sniglet smears on keys and on the word.
    uiWeight: FontWeight.w400,
    buttonLayer: _glossy(const Color(0x40FFFFFF)),
    drawing: ClayDrawingPalette.light,
  );

  static ThemeData clayDark() => _build(
    AppPalette.clayDark,
    Brightness.dark,
    shape: AppShape.clay,
    family: clayFontFamily,
    titleWeight: FontWeight.w800,
    uiWeight: FontWeight.w400,
    buttonLayer: _glossy(const Color(0x33FFFFFF)),
    drawing: ClayDrawingPalette.dark,
  );

  static ThemeData reefLight() => _build(
    AppPalette.reefLight,
    Brightness.light,
    shape: AppShape.reef,
    family: reefFontFamily,
    titleWeight: FontWeight.w700,
    uiWeight: FontWeight.w700,
    drawing: ReefDrawingPalette.light,
  );

  static ThemeData reefDark() => _build(
    AppPalette.reefDark,
    Brightness.dark,
    shape: AppShape.reef,
    family: reefFontFamily,
    titleWeight: FontWeight.w700,
    uiWeight: FontWeight.w700,
    drawing: ReefDrawingPalette.dark,
  );

  static ThemeData comicLight() => _build(
    AppPalette.comicLight,
    Brightness.light,
    shape: AppShape.comic,
    family: comicFontFamily,
    titleWeight: FontWeight.w700,
    // Comic Neue ships in bold only.
    uiWeight: FontWeight.w700,
    drawing: ComicDrawingPalette.light,
  );

  static ThemeData comicDark() => _build(
    AppPalette.comicDark,
    Brightness.dark,
    shape: AppShape.comic,
    family: comicFontFamily,
    titleWeight: FontWeight.w700,
    // Comic Neue ships in bold only.
    uiWeight: FontWeight.w700,
    drawing: ComicDrawingPalette.dark,
  );

  static ThemeData jungleLight() => _build(
    AppPalette.jungleLight,
    Brightness.light,
    shape: AppShape.jungle,
    family: jungleFontFamily,
    // Chewy ships in one weight.
    titleWeight: FontWeight.w400,
    uiWeight: FontWeight.w400,
    drawing: JungleDrawingPalette.light,
  );

  static ThemeData jungleDark() => _build(
    AppPalette.jungleDark,
    Brightness.dark,
    shape: AppShape.jungle,
    family: jungleFontFamily,
    // Chewy ships in one weight.
    titleWeight: FontWeight.w400,
    uiWeight: FontWeight.w400,
    drawing: JungleDrawingPalette.dark,
  );

  static ThemeData polarLight() => _build(
    AppPalette.polarLight,
    Brightness.light,
    shape: AppShape.polar,
    family: polarFontFamily,
    titleWeight: FontWeight.w700,
    // Only the bold of Baloo 2 is bundled.
    uiWeight: FontWeight.w700,
    drawing: PolarDrawingPalette.light,
    buttonLayer: _snowy,
  );

  static ThemeData polarDark() => _build(
    AppPalette.polarDark,
    Brightness.dark,
    shape: AppShape.polar,
    family: polarFontFamily,
    titleWeight: FontWeight.w700,
    // Only the bold of Baloo 2 is bundled.
    uiWeight: FontWeight.w700,
    drawing: PolarDrawingPalette.dark,
    buttonLayer: _snowy,
  );

  static ThemeData circusLight() => _build(
    AppPalette.circusLight,
    Brightness.light,
    shape: AppShape.circus,
    family: circusFontFamily,
    // Lilita One ships in one weight.
    titleWeight: FontWeight.w400,
    uiWeight: FontWeight.w400,
    drawing: CircusDrawingPalette.light,
  );

  static ThemeData circusDark() => _build(
    AppPalette.circusDark,
    Brightness.dark,
    shape: AppShape.circus,
    family: circusFontFamily,
    // Lilita One ships in one weight.
    titleWeight: FontWeight.w400,
    uiWeight: FontWeight.w400,
    drawing: CircusDrawingPalette.dark,
  );

  /// The shaded foot of a glossy piece.
  static const _glossShade = Color(0x1F000000);

  /// A layer painted on every button and key, cut to its shape.
  static ButtonLayerBuilder _onShape(
    Widget Function(BuildContext context, OutlinedBorder shape, Widget? child)
    layer,
  ) =>
      (context, states, child) => Builder(
        builder: (inside) {
          // FilledButton asks not to be clipped, so the layer takes the shape
          // of the button's own Material, which only shows from inside it.
          final shape =
              inside.findAncestorWidgetOfExactType<Material>()!.shape!
                  as OutlinedBorder;
          return layer(inside, shape, child);
        },
      );

  /// A shine along the top of a button or key and a shade along its foot, both
  /// faint enough for a label that reaches them (two lines at 200 %).
  static ButtonLayerBuilder _glossy(Color shine) => _onShape(
    (context, shape, child) => DecoratedBox(
      decoration: ShapeDecoration(
        shape: shape.copyWith(side: BorderSide.none),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            shine,
            shine.withValues(alpha: 0),
            _glossShade.withValues(alpha: 0),
            _glossShade,
          ],
          stops: const [0, 0.18, 0.78, 1],
        ),
      ),
      child: child,
    ),
  );

  /// Snow lying along the top of a button or key, under its outline. It melts
  /// away with enlarged text, whose letters would reach into it.
  static final ButtonLayerBuilder _snowy = _onShape(
    (context, shape, child) => CustomPaint(
      painter:
          MediaQuery.textScalerOf(context).scale(1) >
              SnowCapPainter.maxTextScale
          ? null
          : SnowCapPainter(shape),
      child: child,
    ),
  );

  /// Jersey 10 is narrow and low: this much bigger it reads like the others.
  static const _pixelFontScale = 1.32;

  /// Handwriting is thin: body text takes a heavier weight.
  static const _chalkBodyWeight = FontWeight.w600;

  static TextStyle _text(
    String family,
    double size,
    FontWeight weight, {
    double? height,
    double letterSpacing = 0,
  }) {
    return TextStyle(
      fontFamily: family,
      fontSize: size,
      fontWeight: weight,
      // The fonts ship as variable fonts: drive the weight axis explicitly.
      fontVariations: [FontVariation.weight(weight.value.toDouble())],
      height: height,
      letterSpacing: letterSpacing,
    );
  }

  /// Contour of blocks and controls (buttons, pickers, keys): 3 px of
  /// outline, or of the focus ring while focused. A picker resolves it once for
  /// the whole group, so its chosen option is marked with a check icon.
  static WidgetStateProperty<BorderSide> controlSide(
    AppPalette p,
    AppShape shape,
  ) => WidgetStateProperty.resolveWith(
    (states) => BorderSide(
      color: states.contains(WidgetState.focused) ? p.focusRing : p.outline,
      width: states.contains(WidgetState.focused)
          ? shape.focusWidth
          : shape.outlineWidth,
    ),
  );

  /// Past this a field is a pill and its floating label sits on the curve.
  static const double _maxFieldRadius = 20;

  /// [OutlineInputBorder] only paints circular corners: each one takes the
  /// mean of its two radii, up to [_maxFieldRadius].
  static BorderRadius _circular(BorderRadius r) {
    Radius round(Radius corner) =>
        Radius.circular(math.min((corner.x + corner.y) / 2, _maxFieldRadius));
    return BorderRadius.only(
      topLeft: round(r.topLeft),
      topRight: round(r.topRight),
      bottomLeft: round(r.bottomLeft),
      bottomRight: round(r.bottomRight),
    );
  }

  static OutlineInputBorder _inputBorder(
    Color color,
    AppShape shape,
    double width,
  ) => OutlineInputBorder(
    borderRadius: _circular(shape.radiusControl),
    borderSide: BorderSide(color: color, width: width),
  );

  static ThemeData _build(
    AppPalette p,
    Brightness brightness, {
    required AppShape shape,
    required String family,
    required FontWeight titleWeight,
    FontWeight bodyWeight = FontWeight.w400,
    ThemeExtension<dynamic>? drawing,
    double fontScale = 1,
    // The weight of everything but the big titles, for a font whose heavier
    // weights would smear (or that has none).
    FontWeight? uiWeight,
    // What is painted on every button and key; nothing if null.
    ButtonLayerBuilder? buttonLayer,
  }) {
    TextStyle text(
      double size,
      FontWeight weight, {
      double? height,
      double letterSpacing = 0,
    }) => _text(
      family,
      size * fontScale,
      weight,
      // Bigger letters on the same line height as the other themes.
      height: height == null ? null : height / fontScale,
      letterSpacing: letterSpacing,
    );
    final scheme = ColorScheme(
      brightness: brightness,
      primary: p.accent,
      onPrimary: p.onAccent,
      secondary: p.mint,
      onSecondary: p.onPiece,
      tertiary: p.sunflower,
      onTertiary: p.onPiece,
      error: p.error,
      onError: p.onError,
      surface: p.surface,
      onSurface: p.ink,
    );

    final textTheme = TextTheme(
      displaySmall: text(44, titleWeight, height: 1.1, letterSpacing: -0.4),
      displayMedium: text(56, titleWeight, height: 1.05, letterSpacing: -0.5),
      headlineMedium: text(32, uiWeight ?? FontWeight.w600, height: 1.2),
      headlineSmall: text(24, uiWeight ?? FontWeight.w600, height: 1.2),
      titleLarge: text(22, uiWeight ?? FontWeight.w600, height: 1.2),
      titleMedium: text(17, uiWeight ?? FontWeight.w500, height: 1.3),
      bodyLarge: text(17, uiWeight ?? bodyWeight, height: 1.4),
      bodyMedium: text(15, uiWeight ?? bodyWeight, height: 1.4),
      labelLarge: text(17, uiWeight ?? FontWeight.w600),
    ).apply(bodyColor: p.ink, displayColor: p.ink);

    return ThemeData(
      brightness: brightness,
      colorScheme: scheme,
      fontFamily: family,
      textTheme: textTheme,
      scaffoldBackgroundColor: p.background,
      extensions: [p, shape, ?drawing],
      filledButtonTheme: FilledButtonThemeData(
        style: ButtonStyle(
          minimumSize: const WidgetStatePropertyAll(
            Size(AppSpacing.buttonHeight, AppSpacing.buttonHeight),
          ),
          backgroundColor: WidgetStatePropertyAll(p.accent),
          foregroundColor: WidgetStatePropertyAll(p.onAccent),
          textStyle: WidgetStatePropertyAll(textTheme.titleLarge),
          elevation: const WidgetStatePropertyAll(0),
          shape: WidgetStatePropertyAll(shape.border(shape.radiusButton)),
          side: controlSide(p, shape),
          backgroundBuilder: buttonLayer,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: p.surface,
        labelStyle: textTheme.bodyLarge?.copyWith(color: p.ink),
        floatingLabelStyle: textTheme.bodyLarge?.copyWith(color: p.ink),
        helperStyle: textTheme.bodyMedium?.copyWith(color: p.ink),
        counterStyle: textTheme.bodyMedium?.copyWith(color: p.ink),
        errorStyle: textTheme.bodyMedium?.copyWith(color: p.error),
        errorMaxLines: 3,
        enabledBorder: _inputBorder(p.outline, shape, shape.outlineWidth),
        focusedBorder: _inputBorder(p.focusRing, shape, shape.focusWidth),
        errorBorder: _inputBorder(p.error, shape, shape.outlineWidth),
        focusedErrorBorder: _inputBorder(p.error, shape, shape.focusWidth),
      ),
      focusColor: p.focusRing.withValues(alpha: 0.24),
      // Dialogs draw their own block (BlockPanel) with its outline and shadow.
      dialogTheme: const DialogThemeData(
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
    );
  }
}
