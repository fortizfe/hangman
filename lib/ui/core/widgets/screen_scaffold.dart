import 'package:material_ui/material_ui.dart';

import '../theme/chalk_drawing_palette.dart';
import '../theme/clay_drawing_palette.dart';
import '../theme/constellation_drawing_palette.dart';
import '../theme/glass_drawing_palette.dart';
import '../theme/pixel_drawing_palette.dart';
import '../theme/reef_drawing_palette.dart';
import 'chalkboard_painter.dart';
import 'clay_scenery_painter.dart';
import 'pixel_landscape_painter.dart';
import 'reef_scenery_painter.dart';
import 'sky_painter.dart';
import 'stars_painter.dart';

/// The [Scaffold] of every screen, with the scenery behind it in the themes
/// that have one: clouds in Cristal, stars in Constelación, a notebook or
/// board in Pizarra, hills in Píxel, clay waves in Plastilina, the sea floor in Arrecife. Each screen paints its own, opaque, so route transitions
/// never show two screens through each other.
///
/// The tree is the same in every theme: a different one would rebuild the
/// screen when the theme changes, losing its state and keyboard focus.
class ScreenScaffold extends StatelessWidget {
  const ScreenScaffold({super.key, required this.body});

  final Widget body;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final glass = theme.extension<GlassDrawingPalette>();
    final night = theme.extension<ConstellationDrawingPalette>();
    final board = theme.extension<ChalkDrawingPalette>();
    final pixel = theme.extension<PixelDrawingPalette>();
    final clay = theme.extension<ClayDrawingPalette>();
    final reef = theme.extension<ReefDrawingPalette>();
    return ColoredBox(
      color: theme.scaffoldBackgroundColor,
      child: CustomPaint(
        painter: glass != null
            ? SkyPainter(glass.cloud)
            : night != null
            ? StarsPainter(night.sky)
            : board != null
            ? ChalkboardPainter(board)
            : pixel != null
            ? PixelLandscapePainter(pixel)
            : clay != null
            ? ClaySceneryPainter(clay)
            : reef != null
            ? ReefSceneryPainter(reef)
            : null,
        child: Scaffold(backgroundColor: Colors.transparent, body: body),
      ),
    );
  }
}
