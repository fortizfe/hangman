import 'package:hangman/ui/core/theme/app_theme.dart';
import 'package:hangman/ui/core/theme/chalk_drawing_palette.dart';
import 'package:material_ui/material_ui.dart';

/// Every theme the app ships, named, for tests that must hold in all of them
/// (no scroll, controls inside the safe area, contrast guidelines).
final allThemes = <(String, ThemeData)>[
  ('Bloques light', AppTheme.light()),
  ('Bloques dark', AppTheme.dark()),
  ('Papel light', AppTheme.paperLight()),
  ('Papel dark', AppTheme.paperDark()),
  ('Cristal light', AppTheme.glassLight()),
  ('Cristal dark', AppTheme.glassDark()),
  ('Constelación light', AppTheme.constellationLight()),
  ('Constelación dark', AppTheme.constellationDark()),
  ('Pizarra light', AppTheme.chalkLight()),
  ('Pizarra dark', AppTheme.chalkDark()),
];

/// One theme per style, for the layout matrices (every screen on every
/// supported viewport): light and dark share the same layout, so the dark
/// ones only run where colours matter (contrast guidelines).
final layoutThemes = <(String, ThemeData)>[
  ('Bloques', AppTheme.light()),
  ('Papel', AppTheme.paperLight()),
  ('Cristal', AppTheme.glassLight()),
  ('Constelación', AppTheme.constellationLight()),
  ('Pizarra', AppTheme.chalkLight()),
];

/// [theme] without the squares of the Pizarra notebook, for the text contrast
/// guideline on a short text in a wide box: there the squares outnumber the
/// ink and the guideline takes them for the colour of the text. What text
/// measures on the squares is checked in `chalk_drawing_palette_test.dart`.
ThemeData withoutSquares(ThemeData theme) {
  final chalk = theme.extension<ChalkDrawingPalette>();
  if (chalk == null) return theme;
  return theme.copyWith(
    extensions: [
      ...theme.extensions.values,
      chalk.copyWith(grid: const Color(0x00000000)),
    ],
  );
}
