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

/// Illustration on the left, title and buttons on the right, centred. Short
/// windows (a phone in landscape) tighten margins and title so it all fits.
class HomeExpandedLayout extends StatelessWidget {
  const HomeExpandedLayout({
    super.key,
    required this.localeViewModel,
    required this.themeViewModel,
    required this.onOnePlayer,
    required this.onTwoPlayers,
  });

  static const double _buttonsMaxWidth = 360;

  final LocaleViewModel localeViewModel;
  final ThemeViewModel themeViewModel;
  final VoidCallback onOnePlayer;
  final VoidCallback onTwoPlayers;

  @override
  Widget build(BuildContext context) {
    final short = MediaQuery.sizeOf(context).height < AppSpacing.shortHeight;
    final gap = short ? AppSpacing.s : AppSpacing.xl;
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: AppSpacing.maxContentWidth),
        child: Padding(
          padding: EdgeInsets.all(gap),
          child: Column(
            children: [
              AppTopBar(
                actions: [
                  ThemeButton(viewModel: themeViewModel),
                  LanguageSelector(viewModel: localeViewModel),
                ],
              ),
              Expanded(
                child: Row(
                  children: [
                    Expanded(
                      child: Center(
                        child: Padding(
                          padding: EdgeInsets.symmetric(vertical: gap),
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxHeight: 420),
                            child: BlockHangman(
                              semanticLabel: AppLocalizations.of(context)
                                  .hangmanIllustration,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: gap),
                    Expanded(
                      child: Center(
                        child: SingleChildScrollView(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              HomeTitle(
                                textAlign: TextAlign.start,
                                large: !short,
                              ),
                              SizedBox(height: gap),
                              ConstrainedBox(
                                constraints: const BoxConstraints(
                                  maxWidth: _buttonsMaxWidth,
                                ),
                                child: ModeButtons(
                                  onOnePlayer: onOnePlayer,
                                  onTwoPlayers: onTwoPlayers,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
