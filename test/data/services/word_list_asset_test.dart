import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/data/services/word_list_asset.dart';
import 'package:hangman/domain/models/word.dart';

class _FakeBundle extends AssetBundle {
  _FakeBundle(this.files);

  final Map<String, String> files;

  @override
  Future<ByteData> load(String key) async {
    final content = files[key];
    if (content == null) throw FlutterError('Unable to load asset: $key');
    return ByteData.sublistView(utf8.encode(content));
  }

  @override
  Future<String> loadString(String key, {bool cache = true}) async =>
      utf8.decode((await load(key)).buffer.asUint8List());
}

void main() {
  test(
    'reads assets/words/<language>.json into words with their category',
    () async {
      final asset = WordListAsset(
        _FakeBundle({
          'assets/words/es.json': jsonEncode({
            'categories': [
              {
                'name': 'Animales',
                'words': ['gato', 'ratón'],
              },
              {
                'name': 'Frutas',
                'words': ['piña'],
              },
            ],
          }),
        }),
      );

      expect(await asset.load('es'), const [
        Word(text: 'gato', category: 'Animales'),
        Word(text: 'ratón', category: 'Animales'),
        Word(text: 'piña', category: 'Frutas'),
      ]);
    },
  );

  test('a malformed list is a FormatException', () async {
    final asset = WordListAsset(
      _FakeBundle({'assets/words/es.json': '{"categories": "oops"}'}),
    );

    expect(asset.load('es'), throwsA(isA<FormatException>()));
  });

  test('a missing list fails', () async {
    final asset = WordListAsset(_FakeBundle({}));

    expect(asset.load('fr'), throwsA(isA<FlutterError>()));
  });
}
