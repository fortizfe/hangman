import 'package:hangman/data/services/word_list_asset.dart';
import 'package:hangman/domain/models/word.dart';

/// In-memory word lists; [failuresLeft] loads throw before it starts working.
class FakeWordListAsset implements WordListAsset {
  FakeWordListAsset(this.wordsByLanguage, {this.failuresLeft = 0});

  final Map<String, List<Word>> wordsByLanguage;
  int failuresLeft;
  final List<String> loads = [];

  @override
  Future<List<Word>> load(String languageCode) async {
    loads.add(languageCode);
    if (failuresLeft > 0) {
      failuresLeft--;
      throw const FormatException('broken word list');
    }
    return wordsByLanguage[languageCode]!;
  }
}
