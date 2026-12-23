import 'package:hangman/ui/core/theme/app_palette.dart';
import 'package:hangman/ui/core/theme/app_theme.dart';
import 'package:hangman/ui/core/theme/chalk_drawing_palette.dart';
import 'package:hangman/ui/core/theme/circus_drawing_palette.dart';
import 'package:hangman/ui/core/theme/clay_drawing_palette.dart';
import 'package:hangman/ui/core/theme/comic_drawing_palette.dart';
import 'package:hangman/ui/core/theme/jungle_drawing_palette.dart';
import 'package:hangman/ui/core/theme/pixel_drawing_palette.dart';
import 'package:hangman/ui/core/theme/polar_drawing_palette.dart';
import 'package:hangman/ui/core/theme/reef_drawing_palette.dart';
import 'package:material_ui/material_ui.dart';

/// Every theme the app ships, named, for tests that must hold in all of them
/// (no scroll, controls inside the safe area, contrast guidelines).
final allThemes = <(String, ThemeData)>[
  ('Bloques light', AppTheme.light()),
  ('Bloques dark', AppTheme.dark()),
  ('Pizarra light', AppTheme.chalkLight()),
  ('Pizarra dark', AppTheme.chalkDark()),
  ('Píxel light', AppTheme.pixelLight()),
  ('Píxel dark', AppTheme.pixelDark()),
  ('Plastilina light', AppTheme.clayLight()),
  ('Plastilina dark', AppTheme.clayDark()),
  ('Arrecife light', AppTheme.reefLight()),
  ('Arrecife dark', AppTheme.reefDark()),
  ('Cómic light', AppTheme.comicLight()),
  ('Cómic dark', AppTheme.comicDark()),
  ('Selva light', AppTheme.jungleLight()),
  ('Selva dark', AppTheme.jungleDark()),
  ('Polo Norte light', AppTheme.polarLight()),
  ('Polo Norte dark', AppTheme.polarDark()),
  ('Circo light', AppTheme.circusLight()),
  ('Circo dark', AppTheme.circusDark()),
];

/// One theme per style, for the layout matrices (every screen on every
/// supported viewport): light and dark share the same layout, so the dark
/// ones only run where colours matter (contrast guidelines).
final layoutThemes = <(String, ThemeData)>[
  ('Bloques', AppTheme.light()),
  ('Pizarra', AppTheme.chalkLight()),
  ('Píxel', AppTheme.pixelLight()),
  ('Plastilina', AppTheme.clayLight()),
  ('Arrecife', AppTheme.reefLight()),
  ('Cómic', AppTheme.comicLight()),
  ('Selva', AppTheme.jungleLight()),
  ('Polo Norte', AppTheme.polarLight()),
  ('Circo', AppTheme.circusLight()),
];

/// [theme] without the squares of the Pizarra notebook, the hills and clouds of
/// Píxel, the waves and balls of Plastilina, the sea of Arrecife, the dots of Cómic, the leaves of Selva the snow of Polo Norte or the tent of Circo, for the text
/// contrast guideline on a short text in a wide box: there the scenery
/// outnumbers the ink and the guideline takes it for the colour of the text.
/// What text measures on them is checked in `chalk_drawing_palette_test.dart`,
/// `pixel_drawing_palette_test.dart`, `clay_drawing_palette_test.dart`,
/// `reef_drawing_palette_test.dart`, `comic_theme_test.dart`,
/// `jungle_theme_test.dart`, `polar_theme_test.dart` and
/// `circus_theme_test.dart`.
ThemeData withoutScenery(ThemeData theme) {
  const none = Color(0x00000000);
  final chalk = theme.extension<ChalkDrawingPalette>();
  final pixel = theme.extension<PixelDrawingPalette>();
  final clay = theme.extension<ClayDrawingPalette>();
  final reef = theme.extension<ReefDrawingPalette>();
  final comic = theme.extension<ComicDrawingPalette>();
  final jungle = theme.extension<JungleDrawingPalette>();
  final polar = theme.extension<PolarDrawingPalette>();
  final circus = theme.extension<CircusDrawingPalette>();
  if (chalk == null &&
      pixel == null &&
      clay == null &&
      reef == null &&
      comic == null &&
      jungle == null &&
      polar == null &&
      circus == null) {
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
      ?comic?.copyWith(dot: none),
      ?jungle?.copyWith(backdrop: none),
      ?circus?.copyWith(awning: none, awningAlt: none, bulb: none),
      ?polar?.copyWith(hill: none, flake: none, aurora: none, auroraAlt: none),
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
