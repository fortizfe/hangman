import 'package:material_ui/material_ui.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/view_models/locale_view_model.dart';
import '../../core/view_models/theme_view_model.dart';
import '../../core/widgets/app_top_bar.dart';
import '../../core/widgets/block_hangman.dart';
import '../../core/widgets/language_selector.dart';
import '../../core/widgets/theme_button.dart';
import 'home_title.dart';
import 'mode_buttons.dart';

/// Narrow windows: one column that fills the screen without scrolling — the
/// drawing takes the room left between the title and the buttons, which sit
/// low, in the thumb zone. With enlarged text or a short window the column
/// scrolls instead and the drawing keeps a fixed height.
class HomeCompactLayout extends StatelessWidget {
  const HomeCompactLayout({
    super.key,
    required this.localeViewModel,
    required this.themeViewModel,
    required this.onOnePlayer,
    required this.onTwoPlayers,
  });

  /// Up to this text scale the screen fits; beyond it, it scrolls.
  // ponytail: a text-scale threshold instead of measuring the content, because
  // the SDK's SegmentedButton can't compute intrinsic sizes (needed by
  // SliverFillRemaining). Upgrade: measure once that bug is fixed.
  static const double _maxFillTextScale = 1.3;
  static const double _scrollingDrawingHeight = 240;

  final LocaleViewModel localeViewModel;
  final ThemeViewModel themeViewModel;
  final VoidCallback onOnePlayer;
  final VoidCallback onTwoPlayers;

  @override
  Widget build(BuildContext context) {
    final fills =
        MediaQuery.textScalerOf(context).scale(1) <= _maxFillTextScale &&
        MediaQuery.sizeOf(context).height >= AppSpacing.shortHeight;
    final drawing = Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.l),
      child: Center(
        child: BlockHangman(
          semanticLabel: AppLocalizations.of(context).hangmanIllustration,
        ),
      ),
    );
    final column = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppTopBar(
          actions: [
            ThemeButton(viewModel: themeViewModel),
            LanguageSelector(viewModel: localeViewModel),
          ],
        ),
        const SizedBox(height: AppSpacing.m),
        const HomeTitle(large: true),
        if (fills)
          Expanded(child: drawing)
        else
          SizedBox(height: _scrollingDrawingHeight, child: drawing),
        ModeButtons(onOnePlayer: onOnePlayer, onTwoPlayers: onTwoPlayers),
      ],
    );
    const padding = EdgeInsets.symmetric(
      horizontal: AppSpacing.l,
      vertical: AppSpacing.m,
    );
    return fills
        ? Padding(padding: padding, child: column)
        : SingleChildScrollView(padding: padding, child: column);
  }
}
