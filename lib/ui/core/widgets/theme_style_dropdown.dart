import 'package:material_ui/material_ui.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../theme/app_palette.dart';
import '../theme/app_shape.dart';
import '../theme/app_spacing.dart';
import '../theme/app_theme_style.dart';
import '../view_models/theme_view_model.dart';
import 'block_pressable.dart';
import 'theme_style_sample.dart';

/// The list of themes of the theme panel: a block showing the one in use that
/// unfolds into all of them, each with its sample key. The open list scrolls
/// when it is taller than the window.
class ThemeStyleDropdown extends StatelessWidget {
  const ThemeStyleDropdown({super.key, required this.viewModel});

  final ThemeViewModel viewModel;

  static const double _width = 280;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final palette = theme.extension<AppPalette>()!;
    final shape = AppShape.of(context);
    final radius = BorderRadius.circular(shape.radiusControl);
    final styles = viewModel.styles;

    Widget row(AppThemeStyle style, {required bool marked}) => ConstrainedBox(
      constraints: const BoxConstraints(minHeight: AppSpacing.xxl),
      child: Row(
        spacing: AppSpacing.s,
        children: [
          ThemeStyleSample(style: style),
          Expanded(
            // Large text on a narrow phone: shrink just enough rather than
            // break the name in the middle.
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.centerStart,
              child: Text(style.label(l10n)),
            ),
          ),
          // Never colour alone.
          if (marked) const Icon(Icons.check_rounded),
        ],
      ),
    );

    return SizedBox(
      // Grows with the text so a name does not break; the panel caps it.
      width: MediaQuery.textScalerOf(context).scale(_width),
      child: BlockPressable(
        borderRadius: radius,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: palette.surface,
            borderRadius: radius,
            border: Border.all(
              color: palette.outline,
              width: shape.outlineWidth,
            ),
          ),
          child: MergeSemantics(
            child: Semantics(
              label: l10n.themeStyle,
              button: true,
              child: DropdownButtonHideUnderline(
                child: DropdownButton<AppThemeStyle>(
                  value: viewModel.style,
                  isExpanded: true,
                  // Rows take the height of their text, so a larger text size
                  // never cuts it.
                  itemHeight: null,
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.m),
                  borderRadius: radius,
                  // Opaque: a translucent list would mix with the panel.
                  dropdownColor: palette.solidSurface,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: palette.ink,
                  ),
                  iconEnabledColor: palette.ink,
                  onChanged: (style) => viewModel.selectStyle(style!),
                  selectedItemBuilder: (_) => [
                    for (final style in styles) row(style, marked: false),
                  ],
                  items: [
                    for (final style in styles)
                      DropdownMenuItem(
                        value: style,
                        // The check says nothing to screen readers.
                        child: Semantics(
                          selected: style == viewModel.style,
                          child: row(style, marked: style == viewModel.style),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
