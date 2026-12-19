import 'package:flutter/foundation.dart';

import '../../../domain/models/guess_outcome.dart';
import '../../../domain/models/hangman_game.dart';
import '../../../domain/models/player_slot.dart';
import '../../../domain/models/secret_word.dart';
import '../../../domain/models/secret_word_error.dart';
import '../../../domain/models/two_player_match.dart';
import '../../../domain/models/word.dart';
import 'two_player_phase.dart';

/// State of a two-player match: the written word, the guessing, the score
/// and whose turn it is. Each word keeps the language it was written in.
class TwoPlayerViewModel extends ChangeNotifier {
  TwoPlayerViewModel(this._match);

  TwoPlayerMatch _match;
  TwoPlayerPhase _phase = TwoPlayerPhase.writing;
  HangmanGame? _game;
  String _languageCode = '';
  SecretWordError? _wordError;
  PlayerSlot? _lastScorer;

  TwoPlayerMatch get match => _match;
  TwoPlayerPhase get phase => _phase;
  HangmanGame? get game => _game;

  /// Language the current word was written in (its keyboard).
  String get languageCode => _languageCode;
  SecretWordError? get wordError => _wordError;
  PlayerSlot? get lastScorer => _lastScorer;

  /// Validates [text] for the [languageCode] keyboard; when it is playable the
  /// device is handed to the guesser.
  bool submitWord(String text, String languageCode) {
    if (_phase != TwoPlayerPhase.writing) return false;
    _wordError = validateSecretWord(text, languageCode);
    if (_wordError == null) {
      _languageCode = languageCode;
      _game = HangmanGame(
        word: Word(text: secretWordText(text), category: ''),
        maxMisses: TwoPlayerMatch.maxMisses,
      );
      _phase = TwoPlayerPhase.handOff;
    }
    notifyListeners();
    return _wordError == null;
  }

  void clearWordError() {
    if (_wordError == null) return;
    _wordError = null;
    notifyListeners();
  }

  void startGuessing() {
    if (_phase != TwoPlayerPhase.handOff) return;
    _phase = TwoPlayerPhase.guessing;
    notifyListeners();
  }

  GuessOutcome guess(String letter) {
    final game = _game;
    if (_phase != TwoPlayerPhase.guessing || game == null) {
      return const Ignored();
    }
    final outcome = game.guess(letter);
    if (game.isOver) {
      _lastScorer = _match.awardRound(guessed: game.isWon);
      _phase = _match.winner == null
          ? TwoPlayerPhase.roundOver
          : TwoPlayerPhase.matchOver;
    }
    if (outcome is Hit || outcome is Miss) notifyListeners();
    return outcome;
  }

  void nextRound() {
    if (_phase != TwoPlayerPhase.roundOver) return;
    _match.nextRound();
    _startWriting();
  }

  void rematch() {
    _match = _match.rematch();
    _startWriting();
  }

  void _startWriting() {
    _game = null;
    _wordError = null;
    _lastScorer = null;
    _phase = TwoPlayerPhase.writing;
    notifyListeners();
  }
}
