import 'package:flutter/semantics.dart';
import 'package:material_ui/material_ui.dart';

import '../../../data/repositories/word_repository.dart';
import '../../../domain/models/difficulty.dart';
import '../../../domain/models/sound_effect.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/app_top_bar.dart';
import '../../core/widgets/back_text_button.dart';
import '../../core/widgets/hangman_round_view.dart';
import '../../core/widgets/sound_scope.dart';
import '../view_models/game_status.dart';
import '../view_models/game_view_model.dart';
import 'game_over_panel.dart';
import 'hint_button.dart';
import 'hint_chip.dart';
import 'load_error_panel.dart';

/// One single-player game: owns its [GameViewModel] and plays its words on
/// [HangmanRoundView], with the hint (shown, or asked for in medium) and the
/// end-of-game panel of this mode.
class GameScreen extends StatefulWidget {
  const GameScreen({
    super.key,
    required this.repository,
    required this.difficulty,
    required this.onExit,
    required this.onMenu,
  });

  final WordRepository repository;
  final Difficulty difficulty;
  final VoidCallback onExit;
  final VoidCallback onMenu;

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  GameViewModel? _viewModel;
  final _anotherWordFocus = FocusNode(debugLabel: 'another word');

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _viewModel ??= GameViewModel(
      repository: widget.repository,
      difficulty: widget.difficulty,
      languageCode: Localizations.localeOf(context).languageCode,
    )..start();
  }

  @override
  void dispose() {
    _viewModel?.dispose();
    _anotherWordFocus.dispose();
    super.dispose();
  }

  /// Medium's hint: costs a miss, so it sounds like one and says what is
  /// left along with the category.
  void _takeHint() {
    final vm = _viewModel!;
    if (!vm.takeHint()) return;
    final l10n = AppLocalizations.of(context);
    final game = vm.game!;
    SemanticsService.sendAnnouncement(
      View.of(context),
      '${l10n.hint(game.word.category)}. '
      '${l10n.missesLeft(game.remainingMisses)}',
      Directionality.of(context),
    );
    SoundScope.of(context).play(SoundEffect.miss);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      body: ListenableBuilder(
        listenable: _viewModel!,
        builder: (context, _) {
          final vm = _viewModel!;
          final game = switch (vm.status) {
            GameStatus.loading || GameStatus.error => null,
            _ => vm.game,
          };
          return HangmanRoundView(
            game: game,
            languageCode: vm.languageCode,
            onGuess: vm.guess,
            topBar: AppTopBar(
              leading: BackTextButton(
                label: l10n.exit,
                onPressed: widget.onExit,
              ),
              actions: [
                if (vm.status == GameStatus.playing &&
                    game != null &&
                    vm.showsCategory)
                  HintChip(category: game.word.category),
                if (vm.offersHint)
                  HintButton(enabled: game!.canTakeHint, onPressed: _takeHint),
              ],
            ),
            endAnnouncement: (game) {
              final word = l10n.theWordWas(game.word.text.toUpperCase());
              return '${game.isWon ? l10n.youWon : l10n.youLost} $word';
            },
            endFocusNode: _anotherWordFocus,
            endPanel: game == null
                ? null
                : GameOverPanel(
                    won: game.isWon,
                    word: game.word.text,
                    onAnotherWord: () => vm.nextWord(
                      languageCode: Localizations.localeOf(context)
                          .languageCode,
                    ),
                    onMenu: widget.onMenu,
                    anotherWordFocusNode: _anotherWordFocus,
                  ),
            placeholder: vm.status == GameStatus.error
                ? LoadErrorPanel(onRetry: vm.retry)
                // ponytail: a spinner, not a skeleton — the word list is a
                // local asset and loads at once. Ceiling: a wait the child
                // can notice. Upgrade: a skeleton of the slots and the
                // keyboard with the same sizes.
                : Column(
                    children: [
                      const CircularProgressIndicator(),
                      const SizedBox(height: AppSpacing.m),
                      Text(l10n.loading, textAlign: TextAlign.center),
                    ],
                  ),
          );
        },
      ),
    );
  }
}
