import 'package:hangman/data/repositories/word_repository.dart';
import 'package:hangman/domain/models/difficulty.dart';
import 'package:hangman/domain/models/word.dart';

/// Hands out [words] in order; throws while [failuresLeft] > 0.
class FakeWordRepository implements WordRepository {
  FakeWordRepository(this.words, {this.failuresLeft = 0});

  final List<Word> words;
  int failuresLeft;
  final List<(String, Difficulty)> requests = [];
  var _next = 0;

  @override
  Future<Word> nextWord(String languageCode, Difficulty difficulty) async {
    requests.add((languageCode, difficulty));
    if (failuresLeft > 0) {
      failuresLeft--;
      throw const FormatException('broken word list');
    }
    return words[_next++ % words.length];
  }
}
