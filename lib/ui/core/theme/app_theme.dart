import 'package:material_ui/material_ui.dart';

import 'app_palette.dart';
import 'app_shape.dart';
import 'app_spacing.dart';
import 'chalk_drawing_palette.dart';
import 'constellation_drawing_palette.dart';
import 'glass_drawing_palette.dart';
import 'paper_drawing_palette.dart';
import 'pixel_drawing_palette.dart';

/// Builds the light and dark [ThemeData] of Bloques (Fredoka, chunky blocks),
/// of Papel (Baloo 2, thin cut-paper pieces), of Cristal (Nunito,
/// translucent pieces), of Constelación (Lexend, a starry sky), of Pizarra
/// (Playpen Sans, hand-drawn pieces) and of Píxel (Jersey 10, notched blocks).
abstract final class AppTheme {
  static const fontFamily = 'Fredoka';
  static const paperFontFamily = 'Baloo 2';
  static const glassFontFamily = 'Nunito';
  static const constellationFontFamily = 'Lexend';
  static const chalkFontFamily = 'Playpen Sans';
  static const pixelFontFamily = 'Jersey 10';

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

  static ThemeData paperLight() => _build(
    AppPalette.paperLight,
    Brightness.light,
    shape: AppShape.paper,
    family: paperFontFamily,
    titleWeight: FontWeight.w800,
    drawing: PaperDrawingPalette.light,
  );

  static ThemeData paperDark() => _build(
    AppPalette.paperDark,
    Brightness.dark,
    shape: AppShape.paper,
    family: paperFontFamily,
    titleWeight: FontWeight.w800,
    drawing: PaperDrawingPalette.dark,
  );

  static ThemeData glassLight() => _build(
    AppPalette.glassLight,
    Brightness.light,
    shape: AppShape.glass,
    family: glassFontFamily,
    titleWeight: FontWeight.w900,
    bodyWeight: _glassBodyWeight,
    drawing: GlassDrawingPalette.light,
  );

  static ThemeData glassDark() => _build(
    AppPalette.glassDark,
    Brightness.dark,
    shape: AppShape.glass,
    family: glassFontFamily,
    titleWeight: FontWeight.w900,
    bodyWeight: _glassBodyWeight,
    drawing: GlassDrawingPalette.dark,
  );

  static ThemeData constellationLight() => _build(
    AppPalette.constellationLight,
    Brightness.light,
    shape: AppShape.constellation,
    family: constellationFontFamily,
    titleWeight: FontWeight.w600,
    drawing: ConstellationDrawingPalette.light,
  );

  static ThemeData constellationDark() => _build(
    AppPalette.constellationDark,
    Brightness.dark,
    shape: AppShape.constellation,
    family: constellationFontFamily,
    titleWeight: FontWeight.w600,
    drawing: ConstellationDrawingPalette.dark,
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
    singleWeight: true,
    drawing: PixelDrawingPalette.light,
  );

  static ThemeData pixelDark() => _build(
    AppPalette.pixelDark,
    Brightness.dark,
    shape: AppShape.pixel,
    family: pixelFontFamily,
    titleWeight: FontWeight.w400,
    fontScale: _pixelFontScale,
    singleWeight: true,
    drawing: PixelDrawingPalette.dark,
  );

  /// Jersey 10 is narrow and low: this much bigger it reads like the others.
  static const _pixelFontScale = 1.32;

  /// Handwriting is thin: body text takes a heavier weight.
  static const _chalkBodyWeight = FontWeight.w600;

  /// Nunito is thin: at regular weight a small label washes out.
  static const _glassBodyWeight = FontWeight.w600;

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

  /// [OutlineInputBorder] only paints circular corners: each one takes the
  /// mean of its two radii.
  static BorderRadius _circular(BorderRadius r) {
    Radius round(Radius corner) => Radius.circular((corner.x + corner.y) / 2);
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
    // A font with one weight: asking for more would smear its pixels.
    bool singleWeight = false,
  }) {
    TextStyle text(
      double size,
      FontWeight weight, {
      double? height,
      double letterSpacing = 0,
    }) => _text(
      family,
      size * fontScale,
      singleWeight ? FontWeight.w400 : weight,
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
      surface: p.solidSurface,
      onSurface: p.ink,
    );

    final textTheme = TextTheme(
      displaySmall: text(44, titleWeight, height: 1.1, letterSpacing: -0.4),
      displayMedium: text(56, titleWeight, height: 1.05, letterSpacing: -0.5),
      headlineMedium: text(32, FontWeight.w600, height: 1.2),
      headlineSmall: text(24, FontWeight.w600, height: 1.2),
      titleLarge: text(22, FontWeight.w600, height: 1.2),
      titleMedium: text(17, FontWeight.w500, height: 1.3),
      bodyLarge: text(17, bodyWeight, height: 1.4),
      bodyMedium: text(15, bodyWeight, height: 1.4),
      labelLarge: text(17, FontWeight.w600),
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
