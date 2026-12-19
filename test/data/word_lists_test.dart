import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/domain/models/difficulty.dart';
import 'package:hangman/domain/models/letter_normalizer.dart';

/// Guards the real word lists: whatever a child gets must be playable.
void main() {
  for (final language in ['es', 'en']) {
    group('assets/words/$language.json', () {
      final json = jsonDecode(
        File('assets/words/$language.json').readAsStringSync(),
      ) as Map<String, dynamic>;
      final categories = (json['categories'] as List)
          .cast<Map<String, dynamic>>();
      final words = [
        for (final category in categories)
          ...(category['words'] as List).cast<String>(),
      ];

      test('every category has a name and words', () {
        expect(categories, isNotEmpty);
        for (final category in categories) {
          expect(
            category['name'],
            isA<String>().having((n) => n, 'name', isNotEmpty),
          );
          expect(category['words'], isNotEmpty);
        }
      });

      test('words are lower-case letters only, 3 to 12 long', () {
        for (final word in words) {
          expect(word, word.toLowerCase(), reason: word);
          expect(word.length, inInclusiveRange(3, 12), reason: word);
          expect(
            word.split('').every((c) => isGuessableLetter(normalizeLetter(c))),
            isTrue,
            reason: word,
          );
        }
      });

      test('no word appears twice', () {
        expect(words.toSet().length, words.length);
      });

      test('at least 20 words per difficulty', () {
        for (final difficulty in Difficulty.values) {
          expect(
            words.where(difficulty.matches).length,
            greaterThanOrEqualTo(20),
            reason: difficulty.name,
          );
        }
      });

      if (language == 'en') {
        test('English words need no Ñ', () {
          expect(words.where((w) => w.contains('ñ')), isEmpty);
        });
      }
    });
  }
}
