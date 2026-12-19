import 'package:material_ui/material_ui.dart';

import 'app_palette.dart';
import 'app_spacing.dart';

/// Builds the Bloques light and dark [ThemeData].
abstract final class AppTheme {
  static const fontFamily = 'Fredoka';

  static ThemeData light() => _build(AppPalette.light, Brightness.light);

  static ThemeData dark() => _build(AppPalette.dark, Brightness.dark);

  static TextStyle _fredoka(
    double size,
    FontWeight weight, {
    double? height,
    double letterSpacing = 0,
  }) {
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: size,
      fontWeight: weight,
      // Fredoka ships as a variable font: drive its weight axis explicitly.
      fontVariations: [FontVariation.weight(weight.value.toDouble())],
      height: height,
      letterSpacing: letterSpacing,
    );
  }

  /// Contour of blocks and controls (buttons, pickers, keys): 3 px of
  /// outline, or of the focus ring while focused. A picker resolves it once for
  /// the whole group, so its chosen option is marked with a check icon.
  static WidgetStateProperty<BorderSide> controlSide(AppPalette p) =>
      WidgetStateProperty.resolveWith(
        (states) => BorderSide(
          color: states.contains(WidgetState.focused) ? p.focusRing : p.outline,
          width: AppSpacing.outlineWidth,
        ),
      );

  static OutlineInputBorder _inputBorder(Color color, double width) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusControl),
        borderSide: BorderSide(color: color, width: width),
      );

  static ThemeData _build(AppPalette p, Brightness brightness) {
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
      displaySmall: _fredoka(
        44,
        FontWeight.w700,
        height: 1.1,
        letterSpacing: -0.4,
      ),
      displayMedium: _fredoka(
        56,
        FontWeight.w700,
        height: 1.05,
        letterSpacing: -0.5,
      ),
      headlineMedium: _fredoka(32, FontWeight.w600, height: 1.2),
      headlineSmall: _fredoka(24, FontWeight.w600, height: 1.2),
      titleLarge: _fredoka(22, FontWeight.w600, height: 1.2),
      titleMedium: _fredoka(17, FontWeight.w500, height: 1.3),
      bodyLarge: _fredoka(17, FontWeight.w400, height: 1.4),
      bodyMedium: _fredoka(15, FontWeight.w400, height: 1.4),
      labelLarge: _fredoka(17, FontWeight.w600),
    ).apply(bodyColor: p.ink, displayColor: p.ink);

    return ThemeData(
      brightness: brightness,
      colorScheme: scheme,
      fontFamily: fontFamily,
      textTheme: textTheme,
      scaffoldBackgroundColor: p.background,
      extensions: [p],
      filledButtonTheme: FilledButtonThemeData(
        style: ButtonStyle(
          minimumSize: const WidgetStatePropertyAll(
            Size(AppSpacing.buttonHeight, AppSpacing.buttonHeight),
          ),
          backgroundColor: WidgetStatePropertyAll(p.accent),
          foregroundColor: WidgetStatePropertyAll(p.onAccent),
          textStyle: WidgetStatePropertyAll(textTheme.titleLarge),
          elevation: const WidgetStatePropertyAll(0),
          shape: const WidgetStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.all(
                Radius.circular(AppSpacing.radiusButton),
              ),
            ),
          ),
          side: controlSide(p),
        ),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: ButtonStyle(
          minimumSize: const WidgetStatePropertyAll(Size(48, 48)),
          backgroundColor: WidgetStateProperty.resolveWith(
            (states) =>
                states.contains(WidgetState.selected) ? p.accent : p.surface,
          ),
          foregroundColor: WidgetStateProperty.resolveWith(
            (states) =>
                states.contains(WidgetState.selected) ? p.onAccent : p.ink,
          ),
          textStyle: WidgetStatePropertyAll(textTheme.labelLarge),
          side: controlSide(p),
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
        enabledBorder: _inputBorder(p.outline, AppSpacing.outlineWidth),
        focusedBorder: _inputBorder(p.focusRing, AppSpacing.outlineWidth),
        errorBorder: _inputBorder(p.error, AppSpacing.outlineWidth),
        focusedErrorBorder: _inputBorder(p.error, AppSpacing.outlineWidth),
      ),
      focusColor: p.focusRing.withValues(alpha: 0.24),
    );
  }
}
