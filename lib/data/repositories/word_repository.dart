import 'dart:math';

import '../../domain/models/difficulty.dart';
import '../../domain/models/word.dart';
import '../services/word_list_asset.dart';

/// Hands out random words per language and difficulty without repeating one
/// until all of them have come out during this visit.
class WordRepository {
  WordRepository(this._asset, {Random? random}) : _random = random ?? Random();

  final WordListAsset _asset;
  final Random _random;
  final Map<String, List<Word>> _wordsByLanguage = {};
  final Map<(String, Difficulty), Set<Word>> _used = {};

  Future<Word> nextWord(String languageCode, Difficulty difficulty) async {
    final words = _wordsByLanguage[languageCode] ??= await _asset.load(
      languageCode,
    );
    final candidates = words.where((w) => difficulty.matches(w.text)).toList();
    if (candidates.isEmpty) {
      throw StateError('No $languageCode words for ${difficulty.name}');
    }

    final used = _used.putIfAbsent((languageCode, difficulty), () => {});
    var fresh = candidates.where((w) => !used.contains(w)).toList();
    if (fresh.isEmpty) {
      used.clear();
      fresh = candidates;
    }
    final word = fresh[_random.nextInt(fresh.length)];
    used.add(word);
    return word;
  }
}
