import 'package:material_ui/material_ui.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../theme/app_palette.dart';
import '../theme/app_shape.dart';
import '../theme/app_spacing.dart';
import '../theme/app_theme_style.dart';
import '../view_models/theme_view_model.dart';
import 'block_button.dart';
import 'block_choice.dart';
import 'block_panel.dart';
import 'theme_style_pages.dart';
import 'theme_style_sample.dart';
import 'window_height.dart';

/// The theme picker: a Bloques card with the style (one option per theme in
/// the list) and the mode (auto, light, dark). Every touch applies at once;
/// "Listo", Esc or a tap outside close it. The dialog route traps the focus
/// and gives it back to the button that opened it.
class ThemePanel extends StatelessWidget {
  const ThemePanel({super.key, required this.viewModel});

  final ThemeViewModel viewModel;

  static const double _maxWidth = 560;

  /// Wider on a phone in landscape, so the styles take fewer rows.
  static const double _shortMaxWidth = 640;

  static Future<void> show(BuildContext context, ThemeViewModel viewModel) =>
      showDialog<void>(
        context: context,
        // Dialogs fade and scale in: with reduced motion they just appear.
        animationStyle: MediaQuery.disableAnimationsOf(context)
            ? AnimationStyle.noAnimation
            : null,
        builder: (_) => ThemePanel(viewModel: viewModel),
      );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final palette = theme.extension<AppPalette>()!;
    final short = MediaQuery.sizeOf(context).height < AppSpacing.shortHeight;
    // Margins and gaps tighten so the four styles fit without scrolling.
    final tight = isTightWindow(context);
    final gap = tight ? AppSpacing.s : AppSpacing.m;

    // A short window (a phone in landscape) saves height by putting each title
    // beside its options; if they do not fit side by side, the title goes above.
    Widget group(String title, Widget choice) {
      final heading = ExcludeSemantics(
        child: Text(title, style: theme.textTheme.titleMedium),
      );
      return short
          ? Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: AppSpacing.m,
              runSpacing: AppSpacing.xs,
              children: [heading, choice],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              spacing: AppSpacing.xs,
              children: [heading, choice],
            );
    }

    final paged = viewModel.styles.length > ThemeStylePages.pageSize;
    // The arrows add height: a short window has none to spare, so "Listo"
    // joins the row of the mode.
    final doneBesideMode = paged && short;
    final done = BlockButton(
      color: palette.accent,
      icon: Icons.check_rounded,
      label: Text(l10n.done),
      onPressed: () => Navigator.of(context).pop(),
      autofocus: true,
    );

    return Dialog(
      insetPadding: EdgeInsets.symmetric(
        horizontal: tight ? AppSpacing.s : AppSpacing.l,
        vertical: tight ? AppSpacing.s : AppSpacing.l,
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: short ? _shortMaxWidth : _maxWidth,
        ),
        child: BlockPanel(
          color: palette.solidSurface,
          radius: AppShape.of(context).radiusButton,
          padding: EdgeInsets.all(
            short
                ? AppSpacing.s
                : tight
                ? AppSpacing.m
                : AppSpacing.l,
          ),
          child: SingleChildScrollView(
            child: ListenableBuilder(
              listenable: viewModel,
              builder: (context, _) => Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: gap,
                children: [
                  Semantics(
                    header: true,
                    child: Text(
                      l10n.theme,
                      style: theme.textTheme.headlineSmall,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  // Side by side when they fit (a phone in landscape), one
                  // under the other when they do not.
                  Wrap(
                    spacing: AppSpacing.l,
                    runSpacing: gap,
                    children: [
                      if (paged)
                        ThemeStylePages(viewModel: viewModel)
                      else
                        group(
                          l10n.themeStyle,
                          BlockChoice<AppThemeStyle>(
                            label: l10n.themeStyle,
                            options: [
                              for (final style in viewModel.styles)
                                (style, style.label(l10n)),
                            ],
                            selected: viewModel.style,
                            onSelected: viewModel.selectStyle,
                            sample: (style) => ThemeStyleSample(style: style),
                          ),
                        ),
                      group(
                        l10n.themeMode,
                        BlockChoice<ThemeMode>(
                          label: l10n.themeMode,
                          options: [
                            (ThemeMode.system, l10n.modeAuto),
                            (ThemeMode.light, l10n.modeLight),
                            (ThemeMode.dark, l10n.modeDark),
                          ],
                          selected: viewModel.mode,
                          onSelected: viewModel.selectMode,
                        ),
                      ),
                      if (doneBesideMode) done,
                    ],
                  ),
                  if (!doneBesideMode) done,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
