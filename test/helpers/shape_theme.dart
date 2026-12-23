import 'package:hangman/ui/core/theme/app_palette.dart';
import 'package:hangman/ui/core/theme/app_shape.dart';
import 'package:hangman/ui/core/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

/// The Bloques light theme with another piece [shape] (and optionally another
/// [palette]), to check that widgets take their form from the theme.
ThemeData themeWith(AppShape shape, {AppPalette palette = AppPalette.light}) =>
    AppTheme.light().copyWith(extensions: [palette, shape]);

/// A shape unlike the Bloques one, to prove a widget reads it from the theme.
const otherShape = AppShape(
  outlineWidth: 2,
  pieceDepth: 3,
  buttonDepth: 5,
  radiusControl: BorderRadius.all(Radius.circular(12)),
  radiusButton: BorderRadius.all(Radius.circular(20)),
);
