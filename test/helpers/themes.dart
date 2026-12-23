import 'package:hangman/ui/core/theme/app_palette.dart';
import 'package:hangman/ui/core/theme/app_theme.dart';
import 'package:hangman/ui/core/theme/chalk_drawing_palette.dart';
import 'package:hangman/ui/core/theme/clay_drawing_palette.dart';
import 'package:hangman/ui/core/theme/pixel_drawing_palette.dart';
import 'package:hangman/ui/core/theme/reef_drawing_palette.dart';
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
  ('Píxel light', AppTheme.pixelLight()),
  ('Píxel dark', AppTheme.pixelDark()),
  ('Plastilina light', AppTheme.clayLight()),
  ('Plastilina dark', AppTheme.clayDark()),
  ('Arrecife light', AppTheme.reefLight()),
  ('Arrecife dark', AppTheme.reefDark()),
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
  ('Píxel', AppTheme.pixelLight()),
  ('Plastilina', AppTheme.clayLight()),
  ('Arrecife', AppTheme.reefLight()),
];

/// [theme] without the squares of the Pizarra notebook, the hills and clouds of
/// Píxel, the waves and balls of Plastilina or the sea of Arrecife, for the text
/// contrast guideline on a short text in a wide box: there the scenery
/// outnumbers the ink and the guideline takes it for the colour of the text.
/// What text measures on them is checked in `chalk_drawing_palette_test.dart`,
/// `pixel_drawing_palette_test.dart`, `clay_drawing_palette_test.dart` and
/// `reef_drawing_palette_test.dart`.
ThemeData withoutScenery(ThemeData theme) {
  const none = Color(0x00000000);
  final chalk = theme.extension<ChalkDrawingPalette>();
  final pixel = theme.extension<PixelDrawingPalette>();
  final clay = theme.extension<ClayDrawingPalette>();
  final reef = theme.extension<ReefDrawingPalette>();
  if (chalk == null && pixel == null && clay == null && reef == null) {
    return theme;
  }
  return theme.copyWith(
    // A coloured sky alone can still outnumber the ink of a label that sits
    // half on its field; ink on it is measured in
    // `app_palette_contrast_test.dart`.
    scaffoldBackgroundColor: pixel == null && clay == null && reef == null
        ? null
        : theme.extension<AppPalette>()!.surface,
    extensions: [
      ...theme.extensions.values,
      ?chalk?.copyWith(grid: none),
      ?pixel?.copyWith(hill: none, cloud: none),
      ?clay?.copyWith(
        wave: none,
        waveLine: none,
        balls: const [none, none, none, none],
        ballShade: none,
        ballShine: none,
      ),
      ?reef?.copyWith(
        depth: none,
        ray: none,
        weed: none,
        fish: none,
        fishAlt: none,
        bubble: none,
        glimmer: none,
      ),
    ],
  );
}
