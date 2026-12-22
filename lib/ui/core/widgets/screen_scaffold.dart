import 'package:material_ui/material_ui.dart';

import '../theme/glass_drawing_palette.dart';
import 'sky_painter.dart';

/// The [Scaffold] of every screen, with the sky behind it in the Cristal
/// theme. Each screen paints its own, opaque, so route transitions never show
/// two screens through each other.
class ScreenScaffold extends StatelessWidget {
  const ScreenScaffold({super.key, required this.body});

  final Widget body;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final glass = theme.extension<GlassDrawingPalette>();
    if (glass == null) return Scaffold(body: body);
    return ColoredBox(
      color: theme.scaffoldBackgroundColor,
      child: CustomPaint(
        painter: SkyPainter(glass.cloud),
        child: Scaffold(backgroundColor: Colors.transparent, body: body),
      ),
    );
  }
}
