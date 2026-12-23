import 'package:material_ui/material_ui.dart';

import '../theme/chalk_drawing_palette.dart';
import '../theme/circus_drawing_palette.dart';
import '../theme/clay_drawing_palette.dart';
import '../theme/comic_drawing_palette.dart';
import '../theme/jungle_drawing_palette.dart';
import '../theme/pixel_drawing_palette.dart';
import '../theme/polar_drawing_palette.dart';
import '../theme/reef_drawing_palette.dart';
import 'chalkboard_painter.dart';
import 'circus_scenery_painter.dart';
import 'clay_scenery_painter.dart';
import 'halftone_painter.dart';
import 'jungle_scenery_painter.dart';
import 'pixel_landscape_painter.dart';
import 'polar_scenery_painter.dart';
import 'reef_scenery_painter.dart';

/// The [Scaffold] of every screen, with the scenery behind it in the themes
/// that have one: a notebook or board in Pizarra, hills in Píxel, clay waves in
/// Plastilina, the sea floor in Arrecife, halftone dots in Cómic, big leaves in Selva,
/// snow in Polo Norte. Each screen paints its own, opaque,
/// so route transitions never show two screens through each other.
///
/// The tree is the same in every theme: a different one would rebuild the
/// screen when the theme changes, losing its state and keyboard focus.
class ScreenScaffold extends StatelessWidget {
  const ScreenScaffold({super.key, required this.body});

  final Widget body;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final board = theme.extension<ChalkDrawingPalette>();
    final pixel = theme.extension<PixelDrawingPalette>();
    final clay = theme.extension<ClayDrawingPalette>();
    final reef = theme.extension<ReefDrawingPalette>();
    final comic = theme.extension<ComicDrawingPalette>();
    final jungle = theme.extension<JungleDrawingPalette>();
    final polar = theme.extension<PolarDrawingPalette>();
    final circus = theme.extension<CircusDrawingPalette>();
    return ColoredBox(
      color: theme.scaffoldBackgroundColor,
      child: CustomPaint(
        painter: board != null
            ? ChalkboardPainter(board)
            : pixel != null
            ? PixelLandscapePainter(pixel)
            : clay != null
            ? ClaySceneryPainter(clay)
            : reef != null
            ? ReefSceneryPainter(reef)
            : comic != null
            ? HalftonePainter(comic.dot)
            : jungle != null
            ? JungleSceneryPainter(jungle.backdrop)
            : polar != null
            ? PolarSceneryPainter(polar)
            : circus != null
            ? CircusSceneryPainter(circus, MediaQuery.paddingOf(context))
            : null,
        child: Scaffold(backgroundColor: Colors.transparent, body: body),
      ),
    );
  }
}
