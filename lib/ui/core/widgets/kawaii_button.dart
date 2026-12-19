import 'package:material_ui/material_ui.dart';

import '../theme/app_palette.dart';
import 'pressable.dart';

/// Big, rounded button with instant press feedback: filled with [color], or
/// [KawaiiButton.secondary] for the quiet choice beside the main one.
class KawaiiButton extends StatelessWidget {
  const KawaiiButton({
    super.key,
    required Color this.color,
    required this.icon,
    required this.label,
    required this.onPressed,
    this.focusNode,
  });

  /// Paper with a hairline border, for the action that should not compete.
  const KawaiiButton.secondary({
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
    final style = switch (color) {
      final color? => ButtonStyle(
        backgroundColor: WidgetStatePropertyAll(color),
      ),
      null => ButtonStyle(
        backgroundColor: WidgetStatePropertyAll(palette.surface),
        foregroundColor: WidgetStatePropertyAll(palette.ink),
        side: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.focused)
              ? BorderSide(color: palette.focusRing, width: 3)
              : BorderSide(color: palette.hairline),
        ),
      ),
    };
    return Pressable(
      child: FilledButton.icon(
        onPressed: onPressed,
        focusNode: focusNode,
        style: style,
        icon: Icon(icon),
        label: label,
      ),
    );
  }
}
