import 'package:flutter/foundation.dart';

import '../../../data/repositories/word_repository.dart';
import '../../../domain/models/difficulty.dart';
import '../../../domain/models/guess_outcome.dart';
import '../../../domain/models/hangman_game.dart';
import 'game_status.dart';

/// State of one single-player session: loads words and forwards guesses.
/// A word keeps the language it was picked in until the next word.
class GameViewModel extends ChangeNotifier {
  GameViewModel({
    required this._repository,
    required this.difficulty,
    required this._languageCode,
  });

  final WordRepository _repository;
  final Difficulty difficulty;
  String _languageCode;
  HangmanGame? _game;
  bool _loading = true;
  bool _failed = false;
  bool _disposed = false;

  String get languageCode => _languageCode;

  HangmanGame? get game => _game;

  GameStatus get status {
    if (_loading) return GameStatus.loading;
    if (_failed) return GameStatus.error;
    final game = _game!;
    if (game.isWon) return GameStatus.won;
    if (game.isLost) return GameStatus.lost;
    return GameStatus.playing;
  }

  Future<void> start() => _load();

  Future<void> retry() => _load();

  Future<void> nextWord({required String languageCode}) {
    _languageCode = languageCode;
    return _load();
  }

  GuessOutcome guess(String letter) {
    if (status != GameStatus.playing) return const Ignored();
    final outcome = _game!.guess(letter);
    if (outcome is Hit || outcome is Miss) notifyListeners();
    return outcome;
  }

  Future<void> _load() async {
    _loading = true;
    _failed = false;
    _notify();
    try {
      final word = await _repository.nextWord(_languageCode, difficulty);
      _game = HangmanGame(word: word, maxMisses: difficulty.maxMisses);
    } catch (error) {
      debugPrint('Could not load a word: $error');
      _failed = true;
    }
    _loading = false;
    _notify();
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
