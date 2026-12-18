import 'package:material_ui/material_ui.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/view_models/locale_view_model.dart';
import '../../core/widgets/kawaii_hangman.dart';
import '../../core/widgets/language_selector.dart';
import 'home_title.dart';
import 'mode_buttons.dart';

/// Single scrolling column for narrow windows.
class HomeCompactLayout extends StatelessWidget {
  const HomeCompactLayout({
    super.key,
    required this.localeViewModel,
    required this.onOnePlayer,
    required this.onTwoPlayers,
  });

  final LocaleViewModel localeViewModel;
  final VoidCallback onOnePlayer;
  final VoidCallback onTwoPlayers;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.l),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Align(
            alignment: Alignment.centerRight,
            child: LanguageSelector(viewModel: localeViewModel),
          ),
          const SizedBox(height: AppSpacing.l),
          const HomeTitle(),
          const SizedBox(height: AppSpacing.l),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 260),
              child: KawaiiHangman(
                semanticLabel: AppLocalizations.of(context).hangmanIllustration,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          ModeButtons(onOnePlayer: onOnePlayer, onTwoPlayers: onTwoPlayers),
        ],
      ),
    );
  }
}
