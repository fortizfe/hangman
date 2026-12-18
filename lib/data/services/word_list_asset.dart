import 'dart:convert';

import 'package:flutter/services.dart';

import '../../domain/models/word.dart';

/// Reads the bundled word list of one language: assets/words/<code>.json.
class WordListAsset {
  WordListAsset(this._bundle);

  final AssetBundle _bundle;

  Future<List<Word>> load(String languageCode) async {
    final raw = await _bundle.loadString('assets/words/$languageCode.json');
    final json = jsonDecode(raw);
    if (json is! Map<String, dynamic> || json['categories'] is! List) {
      throw FormatException('Word list $languageCode has no categories');
    }
    return [
      for (final category in json['categories'] as List)
        ..._wordsOf(category, languageCode),
    ];
  }

  Iterable<Word> _wordsOf(Object? category, String languageCode) {
    if (category is! Map<String, dynamic> ||
        category['name'] is! String ||
        category['words'] is! List) {
      throw FormatException('Malformed category in word list $languageCode');
    }
    final name = category['name'] as String;
    return (category['words'] as List).whereType<String>().map(
      (text) => Word(text: text, category: name),
    );
  }
}
