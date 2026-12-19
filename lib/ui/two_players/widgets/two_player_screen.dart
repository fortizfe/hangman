import 'package:flutter/semantics.dart';
import 'package:material_ui/material_ui.dart';

import '../../../domain/models/player_slot.dart';
import '../../../domain/models/sound_effect.dart';
import '../../../domain/models/two_player_match.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../core/theme/motion_tokens.dart';
import '../../core/widgets/app_top_bar.dart';
import '../../core/widgets/back_text_button.dart';
import '../../core/widgets/hangman_round_view.dart';
import '../../core/widgets/misses_left.dart';
import '../view_models/two_player_phase.dart';
import '../view_models/two_player_view_model.dart';
import 'exit_match_dialog.dart';
import 'hand_off_view.dart';
import 'match_over_view.dart';
import 'player_name.dart';
import 'round_over_panel.dart';
import 'scoreboard.dart';
import 'secret_word_error_text.dart';
import 'write_word_view.dart';

/// A two-player match: owns its [TwoPlayerViewModel] and shows the step it is
/// in (write, hand-off, guess, round result, winner). "Exit" asks first.
class TwoPlayerScreen extends StatefulWidget {
  const TwoPlayerScreen({
    super.key,
    required this.match,
    required this.onExit,
    required this.onMenu,
  });

  final TwoPlayerMatch match;
  final VoidCallback onExit;
  final VoidCallback onMenu;

  @override
  State<TwoPlayerScreen> createState() => _TwoPlayerScreenState();
}

class _TwoPlayerScreenState extends State<TwoPlayerScreen> {
  late final _viewModel = TwoPlayerViewModel(widget.match);
  final _nextRoundFocus = FocusNode(debugLabel: 'next round');

  @override
  void dispose() {
    _viewModel.dispose();
    _nextRoundFocus.dispose();
    super.dispose();
  }

  Future<void> _exit() async {
    if (await ExitMatchDialog.show(context)) widget.onExit();
  }

  void _announce(String message) => SemanticsService.sendAnnouncement(
    View.of(context),
    message,
    Directionality.of(context),
  );

  void _submit(String text) {
    final ok = _viewModel.submitWord(
      text,
      Localizations.localeOf(context).languageCode,
    );
    final error = _viewModel.wordError;
    if (!ok && error != null) {
      _announce(secretWordErrorText(AppLocalizations.of(context), error));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListenableBuilder(
        listenable: _viewModel,
        builder: (context, _) => AnimatedSwitcher(
          duration: MediaQuery.disableAnimationsOf(context)
              ? Duration.zero
              : MotionTokens.fade,
          child: _phase(context),
        ),
      ),
    );
  }

  Widget _phase(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final vm = _viewModel;
    final match = vm.match;
    String name(PlayerSlot player) => playerName(l10n, match, player);
    final exit = BackTextButton(label: l10n.exit, onPressed: _exit);
    final topBar = AppTopBar(leading: exit);

    switch (vm.phase) {
      case TwoPlayerPhase.writing:
        return WriteWordView(
          key: const ValueKey('write'),
          writerName: name(match.writer),
          error: vm.wordError,
          onSubmit: _submit,
          onChanged: vm.clearWordError,
          topBar: topBar,
        );
      case TwoPlayerPhase.handOff:
        return HandOffView(
          key: const ValueKey('handOff'),
          guesserName: name(match.guesser),
          onReady: vm.startGuessing,
          topBar: topBar,
        );
      case TwoPlayerPhase.matchOver:
        return MatchOverView(
          key: const ValueKey('matchOver'),
          match: match,
          winnerName: name(match.winner!),
          lastWord: vm.game!.word.text,
          onRematch: vm.rematch,
          onMenu: widget.onMenu,
        );
      case TwoPlayerPhase.guessing || TwoPlayerPhase.roundOver:
        final game = vm.game!;
        return HangmanRoundView(
          key: ObjectKey(game),
          game: game,
          languageCode: vm.languageCode,
          onGuess: vm.guess,
          topBar: AppTopBar(
            leading: exit,
            actions: [
              if (!game.isOver)
                MissesLeft(
                  remaining: game.remainingMisses,
                  total: game.maxMisses,
                ),
            ],
          ),
          scoreboard: Scoreboard(match: match, showGuesser: !game.isOver),
          // The word that wins the match celebrates instead.
          endSound: (_) =>
              match.winner != null ? SoundEffect.celebration : null,
          endAnnouncement: (_) {
            final winner = match.winner;
            final score = scoreLine(l10n, match);
            if (winner == null) {
              return '${l10n.pointFor(name(vm.lastScorer!))}. $score';
            }
            final word = l10n.theWordWas(game.word.text);
            return '${l10n.winner(name(winner))} $word. $score';
          },
          endFocusNode: _nextRoundFocus,
          endPanel: vm.lastScorer == null
              ? null
              : RoundOverPanel(
                  guessed: game.isWon,
                  guesserName: name(match.guesser),
                  scorerName: name(vm.lastScorer!),
                  word: game.word.text,
                  onNextRound: vm.nextRound,
                  nextRoundFocusNode: _nextRoundFocus,
                ),
        );
    }
  }
}
