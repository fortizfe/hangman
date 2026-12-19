import 'package:material_ui/material_ui.dart';

import 'app_palette.dart';
import 'app_spacing.dart';

/// Builds the kawaii light and dark [ThemeData].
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

  /// Border of quiet controls (language and round pickers, keys, secondary
  /// buttons): a hairline at rest, an ink line on the chosen option so it is
  /// not told by its fill alone, and the 3 px focus ring.
  static WidgetStateProperty<BorderSide> controlSide(AppPalette p) =>
      WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.focused)) {
          return BorderSide(color: p.focusRing, width: 3);
        }
        if (states.contains(WidgetState.selected)) {
          return BorderSide(color: p.ink, width: 2);
        }
        return BorderSide(color: p.hairline);
      });

  static OutlineInputBorder _inputBorder(Color color, double width) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusControl),
        borderSide: BorderSide(color: color, width: width),
      );

  static ThemeData _build(AppPalette p, Brightness brightness) {
    final scheme = ColorScheme(
      brightness: brightness,
      primary: p.pink,
      onPrimary: p.onPastel,
      secondary: p.mint,
      onSecondary: p.onPastel,
      tertiary: p.lavender,
      onTertiary: p.onPastel,
      error: p.error,
      onError: p.onError,
      surface: p.surface,
      onSurface: p.ink,
    );

    final textTheme = TextTheme(
      displaySmall: _fredoka(
        40,
        FontWeight.w600,
        height: 1.1,
        letterSpacing: -0.4,
      ),
      displayMedium: _fredoka(
        56,
        FontWeight.w600,
        height: 1.1,
        letterSpacing: -0.6,
      ),
      headlineMedium: _fredoka(32, FontWeight.w600, height: 1.2),
      headlineSmall: _fredoka(24, FontWeight.w600, height: 1.2),
      titleLarge: _fredoka(22, FontWeight.w600, height: 1.2),
      titleMedium: _fredoka(17, FontWeight.w500, height: 1.3),
      bodyLarge: _fredoka(17, FontWeight.w400, height: 1.4),
      bodyMedium: _fredoka(15, FontWeight.w400, height: 1.4),
      labelLarge: _fredoka(17, FontWeight.w600),
    ).apply(bodyColor: p.ink, displayColor: p.ink);

    final focusSide = WidgetStateProperty.resolveWith<BorderSide?>(
      (states) => states.contains(WidgetState.focused)
          ? BorderSide(color: p.focusRing, width: 3)
          : null,
    );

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
            Size(AppSpacing.modeButtonHeight, AppSpacing.modeButtonHeight),
          ),
          backgroundColor: WidgetStatePropertyAll(p.pink),
          foregroundColor: WidgetStatePropertyAll(p.onPastel),
          textStyle: WidgetStatePropertyAll(textTheme.titleLarge),
          elevation: const WidgetStatePropertyAll(0),
          shape: const WidgetStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.all(
                Radius.circular(AppSpacing.radiusButton),
              ),
            ),
          ),
          side: focusSide,
        ),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: ButtonStyle(
          minimumSize: const WidgetStatePropertyAll(Size(48, 48)),
          backgroundColor: WidgetStateProperty.resolveWith(
            (states) =>
                states.contains(WidgetState.selected) ? p.pink : p.surface,
          ),
          foregroundColor: WidgetStateProperty.resolveWith(
            (states) =>
                states.contains(WidgetState.selected) ? p.onPastel : p.ink,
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
        enabledBorder: _inputBorder(p.ink, 1.5),
        focusedBorder: _inputBorder(p.focusRing, 3),
        errorBorder: _inputBorder(p.error, 1.5),
        focusedErrorBorder: _inputBorder(p.error, 3),
      ),
      focusColor: p.focusRing.withValues(alpha: 0.24),
    );
  }
}
