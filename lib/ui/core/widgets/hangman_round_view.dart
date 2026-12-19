import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../domain/models/alphabet.dart';
import '../../../domain/models/guess_outcome.dart';
import '../../../domain/models/hangman_game.dart';
import '../../../domain/models/letter_normalizer.dart';
import '../../../domain/models/sound_effect.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../theme/app_spacing.dart';
import 'game_compact_layout.dart';
import 'game_expanded_layout.dart';
import 'hangman_mood.dart';
import 'block_hangman.dart';
import 'block_hangman_painter.dart';
import 'letter_keyboard.dart';
import 'misses_left.dart';
import 'sound_scope.dart';
import 'word_slots.dart';

/// One word of hangman, as both modes play it: misses left, drawing, slots
/// and keyboard (on-screen and physical), each result announced and heard,
/// and at the end the whole word and the mode's [endPanel] with focus on
/// [endFocusNode]. With no [game] yet it shows [placeholder] (loading,
/// errors).
class HangmanRoundView extends StatefulWidget {
  const HangmanRoundView({
    super.key,
    required this.game,
    required this.languageCode,
    required this.onGuess,
    required this.topBar,
    required this.endAnnouncement,
    this.endSound,
    this.endPanel,
    this.endFocusNode,
    this.scoreboard,
    this.placeholder,
  });

  final HangmanGame? game;
  final String languageCode;
  final GuessOutcome Function(String letter) onGuess;
  final Widget topBar;
  final String Function(HangmanGame game) endAnnouncement;

  /// Sound of the finished word; null (or no function) plays win or lose.
  final SoundEffect? Function(HangmanGame game)? endSound;
  final Widget? endPanel;
  final FocusNode? endFocusNode;
  final Widget? scoreboard;
  final Widget? placeholder;

  @override
  State<HangmanRoundView> createState() => _HangmanRoundViewState();
}

class _HangmanRoundViewState extends State<HangmanRoundView> {
  final _keyboardFocus = FocusNode(debugLabel: 'hangman keyboard');
  HangmanGame? _focusedGame;
  bool _focusedEnd = false;

  @override
  void dispose() {
    _keyboardFocus.dispose();
    super.dispose();
  }

  void _guess(String letter) {
    final game = widget.game;
    if (game == null) return;
    final l10n = AppLocalizations.of(context);
    final outcome = widget.onGuess(letter);
    // The end of the word replaces the last letter's result: it says more.
    final message = switch (outcome) {
      AlreadyTried() || Ignored() => null,
      _ when game.isOver => widget.endAnnouncement(game),
      Hit(:final count) => l10n.letterHit(letter, count),
      Miss(:final remaining) => l10n.letterMiss(letter, remaining),
    };
    if (message != null) {
      SemanticsService.sendAnnouncement(
        View.of(context),
        message,
        Directionality.of(context),
      );
    }
    // Same rule for sound: the ending plays instead of the last letter.
    final sound = switch (outcome) {
      AlreadyTried() || Ignored() => null,
      _ when game.isOver =>
        widget.endSound?.call(game) ??
            (game.isWon ? SoundEffect.win : SoundEffect.lose),
      Hit() => SoundEffect.hit,
      Miss() => SoundEffect.miss,
    };
    if (sound != null) SoundScope.of(context).play(sound);
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    final character = event.character;
    final game = widget.game;
    if (event is! KeyDownEvent ||
        character == null ||
        character.isEmpty ||
        game == null ||
        game.isOver) {
      return KeyEventResult.ignored;
    }
    final letter = normalizeLetter(character);
    if (!alphabetFor(widget.languageCode).contains(letter)) {
      return KeyEventResult.ignored;
    }
    _guess(letter);
    return KeyEventResult.handled;
  }

  /// A new word takes the keyboard focus; a finished one hands it to the
  /// end panel's main button.
  void _moveFocus(HangmanGame? game) {
    if (game == null) return;
    final isNew = !identical(game, _focusedGame);
    final justEnded = game.isOver && !_focusedEnd;
    if (!isNew && !justEnded) return;
    _focusedGame = game;
    _focusedEnd = game.isOver;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (game.isOver) {
        widget.endFocusNode?.requestFocus();
      } else {
        _keyboardFocus.requestFocus();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final game = widget.game;
    _moveFocus(game);
    final drawing = _drawing(game);
    final board = game == null
        ? (widget.placeholder ?? const SizedBox.shrink())
        : _board(game);
    final status = game == null || game.isOver
        ? null
        : MissesLeft(remaining: game.remainingMisses, total: game.maxMisses);
    final compact =
        MediaQuery.sizeOf(context).width < AppSpacing.compactBreakpoint;
    return SafeArea(
      child: Focus(
        focusNode: _keyboardFocus,
        autofocus: true,
        onKeyEvent: _onKey,
        child: compact
            ? GameCompactLayout(
                topBar: widget.topBar,
                scoreboard: widget.scoreboard,
                status: status,
                drawing: drawing,
                board: board,
              )
            : GameExpandedLayout(
                topBar: widget.topBar,
                scoreboard: widget.scoreboard,
                status: status,
                drawing: drawing,
                board: board,
              ),
      ),
    );
  }

  Widget _drawing(HangmanGame? game) {
    final l10n = AppLocalizations.of(context);
    final stage = game == null
        ? 0
        : BlockHangmanPainter.stageFor(
            misses: game.misses,
            maxMisses: game.maxMisses,
          );
    return BlockHangman(
      semanticLabel: l10n.drawingProgress(stage, BlockHangmanPainter.stages),
      stage: stage,
      mood: game?.isLost ?? false ? HangmanMood.sleepy : HangmanMood.happy,
    );
  }

  Widget _board(HangmanGame game) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: game.isOver
          ? [
              WordSlots(slots: game.slots, reveal: game.word.text.split('')),
              const SizedBox(height: AppSpacing.m),
              ?widget.endPanel,
            ]
          : [
              WordSlots(slots: game.slots),
              const SizedBox(height: AppSpacing.s),
              LetterKeyboard(
                languageCode: widget.languageCode,
                stateOf: game.letterState,
                onLetter: _guess,
              ),
            ],
    );
  }
}
