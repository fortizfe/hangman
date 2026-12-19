import 'package:material_ui/material_ui.dart';

import 'pressable.dart';

/// Big, rounded, pastel button with instant press feedback.
class KawaiiButton extends StatelessWidget {
  const KawaiiButton({
    super.key,
    required this.color,
    required this.icon,
    required this.label,
    required this.onPressed,
    this.focusNode,
  });

  final Color color;
  final IconData icon;
  final Widget label;
  final VoidCallback onPressed;
  final FocusNode? focusNode;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      child: FilledButton.icon(
        onPressed: onPressed,
        focusNode: focusNode,
        style: ButtonStyle(backgroundColor: WidgetStatePropertyAll(color)),
        icon: Icon(icon),
        label: label,
      ),
    );
  }
}
