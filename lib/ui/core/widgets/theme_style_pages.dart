import 'package:material_ui/material_ui.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../theme/app_spacing.dart';
import '../theme/app_theme_style.dart';
import '../view_models/theme_view_model.dart';
import 'block_choice.dart';
import 'theme_style_sample.dart';

/// The "Style" group of the theme panel when there are more themes than fit at
/// once: [pageSize] per page, turned with two arrows beside the title. Turning
/// the page picks nothing. It opens on the page of the theme in use.
class ThemeStylePages extends StatefulWidget {
  const ThemeStylePages({super.key, required this.viewModel});

  final ThemeViewModel viewModel;

  // shortcut: four short names per page fit every supported screen; a much
  // longer name can break that (the panel's device matrix tells), shorten it.
  static const int pageSize = 4;

  @override
  State<ThemeStylePages> createState() => _ThemeStylePagesState();
}

class _ThemeStylePagesState extends State<ThemeStylePages> {
  late int _page =
      widget.viewModel.styles.indexOf(widget.viewModel.style) ~/
      ThemeStylePages.pageSize;
  final _previous = FocusNode();
  final _next = FocusNode();

  @override
  void dispose() {
    _previous.dispose();
    _next.dispose();
    super.dispose();
  }

  void _turn(int step, int pages) {
    final pressed = step < 0 ? _previous : _next;
    final other = step < 0 ? _next : _previous;
    final page = _page + step;
    // The arrow about to be disabled would lose the keyboard focus.
    if ((page == 0 || page == pages - 1) && pressed.hasFocus) {
      // After the rebuild: at this point the other arrow may still be disabled.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) other.requestFocus();
      });
    }
    setState(() => _page = page);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final styles = widget.viewModel.styles;
    final pages = (styles.length / ThemeStylePages.pageSize).ceil();

    Widget arrow(int step, IconData icon, String label, FocusNode node) {
      final target = _page + step;
      return IconButton(
        focusNode: node,
        tooltip: label,
        onPressed: target < 0 || target >= pages
            ? null
            : () => _turn(step, pages),
        constraints: const BoxConstraints(
          minWidth: AppSpacing.xxl,
          minHeight: AppSpacing.xxl,
        ),
        icon: Icon(icon),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      spacing: AppSpacing.xs,
      children: [
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: AppSpacing.m,
          children: [
            ExcludeSemantics(
              child: Text(l10n.themeStyle, style: theme.textTheme.titleMedium),
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                arrow(
                  -1,
                  Icons.chevron_left_rounded,
                  l10n.previousThemes,
                  _previous,
                ),
                Semantics(
                  liveRegion: true,
                  // As wide as the widest position: digits differ in width
                  // and the arrow beside must not move.
                  child: IndexedStack(
                    index: _page,
                    alignment: Alignment.center,
                    children: [
                      for (var page = 1; page <= pages; page++)
                        Text(
                          l10n.pagePosition(page, pages),
                          semanticsLabel: l10n.pagePositionLabel(page, pages),
                          style: theme.textTheme.labelLarge,
                        ),
                    ],
                  ),
                ),
                arrow(1, Icons.chevron_right_rounded, l10n.nextThemes, _next),
              ],
            ),
          ],
        ),
        // Every page is laid out, so the panel keeps the size of the tallest
        // and the arrows stay put.
        IndexedStack(
          index: _page,
          children: [
            for (var page = 0; page < pages; page++)
              ExcludeFocus(
                excluding: page != _page,
                child: BlockChoice<AppThemeStyle>(
                  label: l10n.themeStyle,
                  options: [
                    for (final style
                        in styles
                            .skip(page * ThemeStylePages.pageSize)
                            .take(ThemeStylePages.pageSize))
                      (style, style.label(l10n)),
                  ],
                  selected: widget.viewModel.style,
                  onSelected: widget.viewModel.selectStyle,
                  sample: (style) => ThemeStyleSample(style: style),
                ),
              ),
          ],
        ),
      ],
    );
  }
}
