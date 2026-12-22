import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/app/app.dart';
import 'package:hangman/data/repositories/sound_repository.dart';
import 'package:hangman/data/repositories/word_repository.dart';
import 'package:hangman/data/services/create_sound_effect_player.dart';
import 'package:hangman/data/services/word_list_asset.dart';
import 'package:hangman/ui/core/view_models/locale_view_model.dart';
import 'package:hangman/ui/core/view_models/sound_view_model.dart';
import 'package:hangman/ui/core/view_models/theme_view_model.dart';
import 'package:hangman/ui/core/widgets/letter_key.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';

/// A whole two-player match to 3 points from the home page, then a rematch.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Ana and Leo play to 3; Leo wins; rematch starts at zero', (
    tester,
  ) async {
    await tester.pumpWidget(
      App(
        localeViewModel: LocaleViewModel()..select(const Locale('es')),
        themeViewModel: ThemeViewModel(),
        soundViewModel: SoundViewModel(
          SoundRepository(createSoundEffectPlayer()),
        ),
        wordRepository: WordRepository(WordListAsset(rootBundle)),
      ),
    );
    await tester.pumpAndSettle();

    Future<void> tap(Finder finder) async {
      await tester.ensureVisible(finder);
      await tester.tap(finder);
      await tester.pumpAndSettle();
    }

    await tap(find.text('2 jugadores'));
    await tester.enterText(find.byType(TextField).at(0), 'Ana');
    await tester.enterText(find.byType(TextField).at(1), 'Leo');
    await tap(find.text('3 puntos'));
    await tap(find.text('Empezar'));

    // Leo guesses Ana's words and Ana fails Leo's: Leo scores every round.
    for (final leoGuesses in [true, false, true]) {
      await tester.enterText(find.byType(TextField), 'gato');
      await tap(find.text('Listo'));
      await tap(find.text('Estoy listo/a'));
      for (final letter in (leoGuesses ? 'GATO' : 'BCDEFHIJKL').split('')) {
        await tap(
          find.byWidgetPredicate((w) => w is LetterKey && w.letter == letter),
        );
      }
      if (find.text('Siguiente ronda').evaluate().isNotEmpty) {
        await tap(find.text('Siguiente ronda'));
      }
    }

    expect(find.text('¡Leo gana!'), findsOneWidget);
    await tap(find.text('Revancha'));
    expect(find.text('Ana, escribe una palabra secreta'), findsOneWidget);
  });
}
