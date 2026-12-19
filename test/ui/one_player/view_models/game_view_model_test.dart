import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/domain/models/difficulty.dart';
import 'package:hangman/domain/models/guess_outcome.dart';
import 'package:hangman/domain/models/word.dart';
import 'package:hangman/ui/one_player/view_models/game_status.dart';
import 'package:hangman/ui/one_player/view_models/game_view_model.dart';

import '../../../fakes/fake_word_repository.dart';
import '../../../helpers/guess_matchers.dart';

const oso = Word(text: 'oso', category: 'Animales');
const pan = Word(text: 'pan', category: 'Comida');

void main() {
  GameViewModel viewModel(
    FakeWordRepository repository, {
    Difficulty difficulty = Difficulty.easy,
  }) => GameViewModel(
    repository: repository,
    difficulty: difficulty,
    languageCode: 'es',
  );

  test(
    'starts loading, then plays a word of its language and difficulty',
    () async {
      final repository = FakeWordRepository([oso]);
      final vm = viewModel(repository);
      expect(vm.status, GameStatus.loading);

      await vm.start();

      expect(vm.status, GameStatus.playing);
      expect(vm.game!.word, oso);
      expect(vm.game!.maxMisses, Difficulty.easy.maxMisses);
      expect(repository.requests, [('es', Difficulty.easy)]);
    },
  );

  test('a failed load shows the error and retry tries again', () async {
    final vm = viewModel(FakeWordRepository([oso], failuresLeft: 1));

    await vm.start();
    expect(vm.status, GameStatus.error);

    await vm.retry();
    expect(vm.status, GameStatus.playing);
  });

  test('guesses go to the game and notify', () async {
    final vm = viewModel(FakeWordRepository([oso]));
    await vm.start();
    var notified = 0;
    vm.addListener(() => notified++);

    expect(vm.guess('O'), isHit(2));
    expect(notified, 1);
  });

  test('guessing while not playing is ignored', () {
    final vm = viewModel(FakeWordRepository([oso]));

    expect(vm.guess('O'), isA<Ignored>());
  });

  test('reports won and lost', () async {
    final vm = viewModel(FakeWordRepository([oso, pan]));
    await vm.start();
    vm
      ..guess('O')
      ..guess('S');
    expect(vm.status, GameStatus.won);

    await vm.nextWord(languageCode: 'es');
    for (final letter in 'BCDEFGHIJKLM'.split('')) {
      vm.guess(letter);
    }
    expect(vm.status, GameStatus.lost);
  });

  test('the word keeps its language; the next word uses the new one', () async {
    final repository = FakeWordRepository([oso, pan]);
    final vm = viewModel(repository);
    await vm.start();
    expect(vm.languageCode, 'es');

    await vm.nextWord(languageCode: 'en');

    expect(vm.languageCode, 'en');
    expect(vm.game!.word, pan);
    expect(repository.requests.last, ('en', Difficulty.easy));
  });

  test('does not notify after being disposed', () async {
    final vm = viewModel(FakeWordRepository([oso]));
    final loading = vm.start();
    vm.dispose();

    await expectLater(loading, completes);
  });

  group('hint', () {
    test('easy shows the category and offers nothing', () async {
      final vm = viewModel(FakeWordRepository([oso]));
      await vm.start();

      expect((vm.showsCategory, vm.offersHint), (true, false));
    });

    test('hard shows nothing and offers nothing', () async {
      final vm = viewModel(
        FakeWordRepository([oso]),
        difficulty: Difficulty.hard,
      );
      await vm.start();

      expect((vm.showsCategory, vm.offersHint), (false, false));
      expect(vm.takeHint(), isFalse);
    });

    test('medium offers it; taking it shows the category for a miss', () async {
      final vm = viewModel(
        FakeWordRepository([oso, pan]),
        difficulty: Difficulty.medium,
      );
      await vm.start();
      expect((vm.showsCategory, vm.offersHint), (false, true));
      var notified = 0;
      vm.addListener(() => notified++);

      expect(vm.takeHint(), isTrue);

      expect((vm.showsCategory, vm.offersHint), (true, false));
      expect(vm.game!.remainingMisses, Difficulty.medium.maxMisses - 1);
      expect(notified, 1);
    });

    test('the next word, in another language, offers it again', () async {
      final vm = viewModel(
        FakeWordRepository([oso, pan]),
        difficulty: Difficulty.medium,
      );
      await vm.start();
      vm.takeHint();

      await vm.nextWord(languageCode: 'en');

      expect((vm.showsCategory, vm.offersHint), (false, true));
    });

    test('no hint once the word is over', () async {
      final vm = viewModel(
        FakeWordRepository([oso]),
        difficulty: Difficulty.medium,
      );
      await vm.start();
      vm
        ..guess('O')
        ..guess('S');

      expect(vm.offersHint, isFalse);
      expect(vm.takeHint(), isFalse);
    });
  });
}
