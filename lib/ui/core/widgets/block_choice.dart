import 'package:material_ui/material_ui.dart';

import '../theme/app_palette.dart';
import '../theme/app_spacing.dart';
import 'block_pressable.dart';

/// Pick one of a few [options] (value and text) with toy blocks that sink:
/// the [selected] one is sunflower with a check (never colour alone). Read as
/// a group named [label] whose options say whether they are selected.
class BlockChoice<T> extends StatelessWidget {
  const BlockChoice({
    super.key,
    required this.label,
    required this.options,
    required this.selected,
    required this.onSelected,
  });

  final String label;
  final List<(T, String)> options;
  final T selected;
  final ValueChanged<T> onSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final palette = theme.extension<AppPalette>()!;
    const radius = BorderRadius.all(Radius.circular(AppSpacing.radiusControl));

    Widget option(T value, String text) {
      final chosen = value == selected;
      final foreground = chosen ? palette.onPiece : palette.ink;
      return MergeSemantics(
        child: Semantics(
          selected: chosen,
          inMutuallyExclusiveGroup: true,
          child: BlockPressable(
            borderRadius: radius,
            child: FilledButton.icon(
              onPressed: () => onSelected(value),
              style: ButtonStyle(
                minimumSize: const WidgetStatePropertyAll(Size(48, 48)),
                padding: const WidgetStatePropertyAll(
                  EdgeInsets.symmetric(horizontal: AppSpacing.m),
                ),
                backgroundColor: WidgetStatePropertyAll(
                  chosen ? palette.sunflower : palette.surface,
                ),
                foregroundColor: WidgetStatePropertyAll(foreground),
                textStyle: WidgetStatePropertyAll(theme.textTheme.labelLarge),
                side: WidgetStatePropertyAll(
                  BorderSide(
                    color: palette.outline,
                    width: AppSpacing.outlineWidth,
                  ),
                ),
                shape: const WidgetStatePropertyAll(
                  RoundedRectangleBorder(borderRadius: radius),
                ),
                splashFactory: NoSplash.splashFactory,
              ),
              icon: chosen ? const Icon(Icons.check_rounded) : null,
              label: Text(text),
            ),
          ),
        ),
      );
    }

    return Semantics(
      label: label,
      container: true,
      explicitChildNodes: true,
      child: Wrap(
        alignment: WrapAlignment.center,
        spacing: AppSpacing.s,
        // Room for each block's shadow when the options wrap.
        runSpacing: AppSpacing.s + AppSpacing.blockDepth,
        children: [for (final (value, text) in options) option(value, text)],
      ),
    );
  }
}
