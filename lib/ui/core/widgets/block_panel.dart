import 'package:material_ui/material_ui.dart';

import '../theme/app_palette.dart';
import '../theme/app_shape.dart';
import '../theme/app_spacing.dart';

/// A toy block that is not pressed (a score card, a dialog, a badge): filled
/// with [color], a 3 px outline and the solid shadow one block deep, with
/// room left below so the shadow is never covered.
class BlockPanel extends StatelessWidget {
  const BlockPanel({
    super.key,
    required this.color,
    required this.child,
    this.radius,
    this.padding = const EdgeInsets.all(AppSpacing.s),
  });

  final Color color;
  final Widget child;

  /// Corner radius; the shape's control radius if null.
  final double? radius;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<AppPalette>()!;
    final shape = AppShape.of(context);
    return Padding(
      padding: EdgeInsets.only(bottom: shape.pieceDepth),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(radius ?? shape.radiusControl),
          border: Border.all(color: palette.outline, width: shape.outlineWidth),
          boxShadow: [
            BoxShadow(
              color: palette.shadow,
              offset: Offset(0, shape.pieceDepth),
            ),
          ],
        ),
        child: Padding(padding: padding, child: child),
      ),
    );
  }
}
