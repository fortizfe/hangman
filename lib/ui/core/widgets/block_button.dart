import 'package:material_ui/material_ui.dart';

import '../theme/app_palette.dart';
import '../theme/app_spacing.dart';
import '../theme/app_theme.dart';
import 'block_pressable.dart';

/// Big toy-block button that sinks when pressed: filled with [color] (the
/// accent writes in onAccent, a piece colour in onPiece), or
/// [BlockButton.secondary] for the quiet choice beside the main one.
class BlockButton extends StatelessWidget {
  const BlockButton({
    super.key,
    required Color this.color,
    required this.icon,
    required this.label,
    required this.onPressed,
    this.focusNode,
  });

  /// Surface with the outline, for the action that should not compete.
  const BlockButton.secondary({
    super.key,
    required this.icon,
    required this.label,
    required this.onPressed,
    this.focusNode,
  }) : color = null;

  /// Fill colour; null for the secondary style.
  final Color? color;
  final IconData icon;
  final Widget label;
  final VoidCallback onPressed;
  final FocusNode? focusNode;

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<AppPalette>()!;
    final (background, foreground) = switch (color) {
      final color? when color == palette.accent => (color, palette.onAccent),
      final color? => (color, palette.onPiece),
      null => (palette.surface, palette.ink),
    };
    return BlockPressable(
      borderRadius: BorderRadius.circular(AppSpacing.radiusButton),
      child: FilledButton.icon(
        onPressed: onPressed,
        focusNode: focusNode,
        style: ButtonStyle(
          backgroundColor: WidgetStatePropertyAll(background),
          foregroundColor: WidgetStatePropertyAll(foreground),
          side: AppTheme.controlSide(palette),
          splashFactory: NoSplash.splashFactory,
        ),
        icon: Icon(icon),
        label: label,
      ),
    );
  }
}
