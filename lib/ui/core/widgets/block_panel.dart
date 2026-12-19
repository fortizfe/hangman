import 'package:material_ui/material_ui.dart';

import '../theme/app_palette.dart';
import '../theme/app_spacing.dart';

/// A toy block that is not pressed (a score card, a dialog, a badge): filled
/// with [color], a 3 px outline and the solid shadow one block deep, with
/// room left below so the shadow is never covered.
class BlockPanel extends StatelessWidget {
  const BlockPanel({
    super.key,
    required this.color,
    required this.child,
    this.radius = AppSpacing.radiusControl,
    this.padding = const EdgeInsets.all(AppSpacing.s),
  });

  final Color color;
  final Widget child;
  final double radius;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<AppPalette>()!;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.blockDepth),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(radius),
          border: Border.all(
            color: palette.outline,
            width: AppSpacing.outlineWidth,
          ),
          boxShadow: [
            BoxShadow(
              color: palette.shadow,
              offset: const Offset(0, AppSpacing.blockDepth),
            ),
          ],
        ),
        child: Padding(padding: padding, child: child),
      ),
    );
  }
}
