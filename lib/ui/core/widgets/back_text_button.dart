import 'package:material_ui/material_ui.dart';

import '../theme/app_palette.dart';

/// "← Back"-style text button for leaving a screen, at least 48×48.
class BackTextButton extends StatelessWidget {
  const BackTextButton({
    super.key,
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        foregroundColor: Theme.of(context).extension<AppPalette>()!.ink,
        minimumSize: const Size(48, 48),
      ),
      icon: const Icon(Icons.arrow_back_rounded),
      label: Text(label),
    );
  }
}
