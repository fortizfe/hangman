import 'package:material_ui/material_ui.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/view_models/locale_view_model.dart';
import '../../core/widgets/app_top_bar.dart';
import '../../core/widgets/kawaii_hangman.dart';
import '../../core/widgets/language_selector.dart';
import 'home_title.dart';
import 'mode_buttons.dart';

/// Illustration on the left, title and buttons on the right, centred.
class HomeExpandedLayout extends StatelessWidget {
  const HomeExpandedLayout({
    super.key,
    required this.localeViewModel,
    required this.onOnePlayer,
    required this.onTwoPlayers,
  });

  static const double _buttonsMaxWidth = 360;

  final LocaleViewModel localeViewModel;
  final VoidCallback onOnePlayer;
  final VoidCallback onTwoPlayers;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: AppSpacing.maxContentWidth),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(
            children: [
              AppTopBar(
                actions: [LanguageSelector(viewModel: localeViewModel)],
              ),
              Expanded(
                child: Row(
                  children: [
                    Expanded(
                      child: Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxHeight: 420),
                          child: KawaiiHangman(
                            semanticLabel: AppLocalizations.of(context)
                                .hangmanIllustration,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.xl),
                    Expanded(
                      child: Center(
                        child: SingleChildScrollView(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const HomeTitle(
                                textAlign: TextAlign.start,
                                large: true,
                              ),
                              const SizedBox(height: AppSpacing.xl),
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
