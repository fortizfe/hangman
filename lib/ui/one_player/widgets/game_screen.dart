import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../data/repositories/word_repository.dart';
import '../../../domain/models/alphabet.dart';
import '../../../domain/models/difficulty.dart';
import '../../../domain/models/guess_outcome.dart';
import '../../../domain/models/hangman_game.dart';
import '../../../domain/models/letter_normalizer.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/hangman_mood.dart';
import '../../core/widgets/kawaii_hangman.dart';
import '../../core/widgets/kawaii_hangman_painter.dart';
import '../view_models/game_status.dart';
import '../view_models/game_view_model.dart';
import 'game_compact_layout.dart';
import 'game_expanded_layout.dart';
import 'game_over_panel.dart';
import 'game_top_bar.dart';
import 'hint_chip.dart';
import 'letter_keyboard.dart';
import 'load_error_panel.dart';
import 'word_slots.dart';

/// One single-player game: owns its [GameViewModel], takes letters from the
/// on-screen and the physical keyboard and announces each result.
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
  final _keyboardFocus = FocusNode(debugLabel: 'game keyboard');
  final _anotherWordFocus = FocusNode(debugLabel: 'another word');
  GameStatus? _shownStatus;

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
    _keyboardFocus.dispose();
    _anotherWordFocus.dispose();
    super.dispose();
  }

  void _guess(String letter) {
    final l10n = AppLocalizations.of(context);
    final vm = _viewModel!;
    final outcome = vm.guess(letter);
    final word = vm.game!.word.text.toUpperCase();
    // The end of the game replaces the last letter's result: it says more.
    final message = switch ((vm.status, outcome)) {
      (_, AlreadyTried() || Ignored()) => null,
      (GameStatus.won, _) => '${l10n.youWon} ${l10n.theWordWas(word)}',
      (GameStatus.lost, _) => '${l10n.youLost} ${l10n.theWordWas(word)}',
      (_, Hit(:final count)) => l10n.letterHit(letter, count),
      (_, Miss(:final remaining)) => l10n.letterMiss(letter, remaining),
    };
    if (message != null) {
      SemanticsService.sendAnnouncement(
        View.of(context),
        message,
        Directionality.of(context),
      );
    }
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    final character = event.character;
    if (event is! KeyDownEvent || character == null || character.isEmpty) {
      return KeyEventResult.ignored;
    }
    final vm = _viewModel!;
    final letter = normalizeLetter(character);
    if (vm.status != GameStatus.playing ||
        !alphabetFor(vm.languageCode).contains(letter)) {
      return KeyEventResult.ignored;
    }
    _guess(letter);
    return KeyEventResult.handled;
  }

  void _anotherWord() {
    _viewModel!.nextWord(
      languageCode: Localizations.localeOf(context).languageCode,
    );
    _keyboardFocus.requestFocus();
  }

  void _focusOnGameOver(GameStatus status) {
    if (status == _shownStatus) return;
    _shownStatus = status;
    if (status == GameStatus.won || status == GameStatus.lost) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _anotherWordFocus.requestFocus();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Focus(
          focusNode: _keyboardFocus,
          autofocus: true,
          onKeyEvent: _onKey,
          child: ListenableBuilder(
            listenable: _viewModel!,
            builder: (context, _) {
              final vm = _viewModel!;
              _focusOnGameOver(vm.status);
              final game = vm.status == GameStatus.loading ? null : vm.game;
              final topBar = GameTopBar(
                onExit: widget.onExit,
                remaining: vm.status == GameStatus.playing
                    ? game?.remainingMisses
                    : null,
              );
              final drawing = _drawing(game, vm.status);
              final board = _board(vm);
              final compact =
                  MediaQuery.sizeOf(context).width <
                  AppSpacing.compactBreakpoint;
              return compact
                  ? GameCompactLayout(
                      topBar: topBar,
                      drawing: drawing,
                      board: board,
                    )
                  : GameExpandedLayout(
                      topBar: topBar,
                      drawing: drawing,
                      board: board,
                    );
            },
          ),
        ),
      ),
    );
  }

  Widget _drawing(HangmanGame? game, GameStatus status) {
    final l10n = AppLocalizations.of(context);
    final stage = game == null
        ? 0
        : KawaiiHangmanPainter.stageFor(
            misses: game.misses,
            maxMisses: game.maxMisses,
          );
    return KawaiiHangman(
      semanticLabel: l10n.drawingProgress(stage, KawaiiHangmanPainter.stages),
      stage: stage,
      mood: status == GameStatus.lost ? HangmanMood.sleepy : HangmanMood.happy,
    );
  }

  Widget _board(GameViewModel vm) {
    final l10n = AppLocalizations.of(context);
    final game = vm.game;
    final children = switch (vm.status) {
      // ponytail: a spinner, not a skeleton — the word list is a local asset
      // and loads at once. Ceiling: a wait the child can notice. Upgrade:
      // a skeleton of the slots and the keyboard with the same sizes.
      GameStatus.loading => [
        const Center(child: CircularProgressIndicator()),
        const SizedBox(height: AppSpacing.m),
        Text(l10n.loading, textAlign: TextAlign.center),
      ],
      GameStatus.error => [LoadErrorPanel(onRetry: vm.retry)],
      GameStatus.playing => [
        if (vm.difficulty.showsHint) ...[
          Center(child: HintChip(category: game!.word.category)),
          const SizedBox(height: AppSpacing.l),
        ],
        WordSlots(slots: game!.slots),
        const SizedBox(height: AppSpacing.l),
        LetterKeyboard(
          languageCode: vm.languageCode,
          stateOf: game.letterState,
          onLetter: _guess,
        ),
      ],
      GameStatus.won || GameStatus.lost => [
        WordSlots(slots: game!.word.text.split('')),
        const SizedBox(height: AppSpacing.l),
        GameOverPanel(
          won: vm.status == GameStatus.won,
          word: game.word.text,
          onAnotherWord: _anotherWord,
          onMenu: widget.onMenu,
          anotherWordFocusNode: _anotherWordFocus,
        ),
      ],
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: children,
    );
  }
}
