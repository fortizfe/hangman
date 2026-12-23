import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/domain/models/difficulty.dart';
import 'package:hangman/domain/models/letter_normalizer.dart';
import 'package:hangman/domain/models/word.dart';
import 'package:hangman/domain/models/word_difficulty.dart';

const categoryNames = {
  'es': [
    'Animales',
    'Frutas y verduras',
    'Comida',
    'Juguetes y juegos',
    'Naturaleza',
    'Cosas de casa',
    'Transportes',
    'Ropa y complementos',
    'Colegio',
    'Profesiones',
    'Deportes y música',
  ],
  'en': [
    'Animals',
    'Fruit and vegetables',
    'Food',
    'Toys and games',
    'Nature',
    'Home',
    'Transport',
    'Clothes and accessories',
    'School',
    'Jobs',
    'Sports and music',
  ],
};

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

      test('the 11 categories, each with 45+ words', () {
        expect([
          for (final category in categories) category['name'],
        ], categoryNames[language]);
        for (final category in categories) {
          expect(
            (category['words'] as List).length,
            greaterThanOrEqualTo(45),
            reason: category['name'] as String,
          );
        }
      });

      test('words are lower-case letters only, 4 to 12 long', () {
        for (final word in words) {
          expect(word, word.toLowerCase(), reason: word);
          expect(
            word.length,
            inInclusiveRange(minWordLetters, 12),
            reason: word,
          );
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

      test('each difficulty has 200+ words and is harder than the last', () {
        final split = splitByDifficulty([
          for (final text in words) Word(text: text, category: ''),
        ], language);
        var previousMean = -1.0;
        for (final difficulty in Difficulty.values) {
          final texts = [for (final w in split[difficulty]!) w.text];
          expect(
            texts.length,
            greaterThanOrEqualTo(200),
            reason: '${difficulty.name}: 3 × 200 keeps the bank at 600+ words',
          );
          final mean =
              texts
                  .map((t) => guessingMisses(t, language))
                  .reduce((a, b) => a + b) /
              texts.length;
          expect(mean, greaterThan(previousMean), reason: difficulty.name);
          previousMean = mean;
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
