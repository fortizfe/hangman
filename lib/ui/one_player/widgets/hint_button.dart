import 'package:material_ui/material_ui.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../../core/theme/app_palette.dart';
import '../../core/theme/app_shape.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/block_pressable.dart';

/// Medium's hint, asked for in the top bar: a small toy block, 48 px high so
/// the bar keeps its height. Disabled (one miss left) it greys out and says
/// why instead.
class HintButton extends StatelessWidget {
  const HintButton({super.key, required this.enabled, required this.onPressed});

  final bool enabled;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final palette = Theme.of(context).extension<AppPalette>()!;
    final shape = AppShape.of(context);
    final radius = BorderRadius.circular(shape.radiusControl);
    final (background, foreground) = enabled
        ? (palette.sunflower, palette.onPiece)
        : (palette.muted, palette.ink);
    return BlockPressable(
      borderRadius: radius,
      enabled: enabled,
      child: FilledButton.icon(
        onPressed: enabled ? onPressed : null,
        style: ButtonStyle(
          minimumSize: const WidgetStatePropertyAll(Size(48, 48)),
          padding: const WidgetStatePropertyAll(
            EdgeInsets.symmetric(horizontal: AppSpacing.m),
          ),
          backgroundColor: WidgetStatePropertyAll(background),
          foregroundColor: WidgetStatePropertyAll(foreground),
          textStyle: WidgetStatePropertyAll(
            Theme.of(context).textTheme.titleMedium,
          ),
          splashFactory: NoSplash.splashFactory,
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(borderRadius: radius),
          ),
          // Always the outline: focus shows as BlockPressable's ring.
          side: WidgetStatePropertyAll(
            BorderSide(color: palette.outline, width: shape.outlineWidth),
          ),
        ),
        icon: Icon(enabled ? Icons.lightbulb_rounded : Icons.block_rounded),
        label: Text(enabled ? l10n.hintButton : l10n.hintUnavailable),
      ),
    );
  }
}
