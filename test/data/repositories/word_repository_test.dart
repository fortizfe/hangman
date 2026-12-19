import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/data/repositories/word_repository.dart';
import 'package:hangman/domain/models/difficulty.dart';
import 'package:hangman/domain/models/word.dart';

import '../../fakes/fake_word_list_asset.dart';

List<Word> words(String category, String texts) => [
  for (final text in texts.split(' ')) Word(text: text, category: category),
];

void main() {
  // Misses in Spanish: eeee 0, aaaa 1, oooo 2, ssss 3, rrrr 4, nnnn 5.
  final es = words('Cosas', 'sol nnnn rrrr eeee ssss aaaa oooo');
  // Misses in English: eeee 0, tttt 1, aaaa 2.
  final en = words('Things', 'cat aaaa tttt eeee');

  WordRepository repository(FakeWordListAsset asset) =>
      WordRepository(asset, random: Random(7));

  test(
    'returns a word of the difficulty third in the asked language',
    () async {
      final repo = repository(FakeWordListAsset({'es': es, 'en': en}));

      expect(
        (await repo.nextWord('es', Difficulty.medium)).text,
        isIn(['oooo', 'ssss']),
      );
      expect((await repo.nextWord('en', Difficulty.hard)).text, 'aaaa');
    },
  );

  test('never hands out a word under 4 letters', () async {
    final repo = repository(FakeWordListAsset({'es': es}));

    final easy = {
      for (var i = 0; i < 6; i++)
        (await repo.nextWord('es', Difficulty.easy)).text,
    };
    expect(easy, {'eeee', 'aaaa'});
  });

  test(
    'does not repeat until every word of that difficulty came out',
    () async {
      final repo = repository(FakeWordListAsset({'es': es}));

      final firstRound = {
        for (var i = 0; i < 2; i++)
          (await repo.nextWord('es', Difficulty.hard)).text,
      };
      expect(firstRound, {'rrrr', 'nnnn'});

      final afterExhausting = await repo.nextWord('es', Difficulty.hard);
      expect(firstRound, contains(afterExhausting.text));
    },
  );

  test('loads each language once', () async {
    final asset = FakeWordListAsset({'es': es, 'en': en});
    final repo = repository(asset);

    await repo.nextWord('es', Difficulty.easy);
    await repo.nextWord('es', Difficulty.easy);
    await repo.nextWord('en', Difficulty.easy);

    expect(asset.loads, ['es', 'en']);
  });

  test('a failed load is retried on the next request', () async {
    final asset = FakeWordListAsset({'es': es}, failuresLeft: 1);
    final repo = repository(asset);

    await expectLater(
      repo.nextWord('es', Difficulty.easy),
      throwsA(isA<FormatException>()),
    );
    expect((await repo.nextWord('es', Difficulty.easy)).text, isNotEmpty);
    expect(asset.loads, ['es', 'es']);
  });

  test('a language without words for the difficulty is a StateError', () async {
    final repo = repository(
      FakeWordListAsset({'en': words('Things', 'cat eeee')}),
    );

    expect(repo.nextWord('en', Difficulty.medium), throwsStateError);
  });
}
