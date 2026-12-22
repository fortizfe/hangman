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

/// A whole single-player game with the real word lists: pick "easy", try
/// every letter until the game ends, then play another word.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('play an easy word to the end and start another', (tester) async {
    final localeViewModel = LocaleViewModel()..select(const Locale('es'));
    await tester.pumpWidget(
      App(
        localeViewModel: localeViewModel,
        themeViewModel: ThemeViewModel(),
        soundViewModel: SoundViewModel(
          SoundRepository(createSoundEffectPlayer()),
        ),
        wordRepository: WordRepository(WordListAsset(rootBundle)),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('1 jugador'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Fácil'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Pista: '), findsOneWidget);

    for (final letter in 'AEIOUSRNLTCMPDBGÑZYXWVQKJHF'.split('')) {
      if (find.text('Otra palabra').evaluate().isNotEmpty) break;
      final key = find.byWidgetPredicate(
        (w) => w is LetterKey && w.letter == letter,
      );
      await tester.ensureVisible(key);
      await tester.tap(key);
      await tester.pumpAndSettle();
    }

    expect(find.textContaining('La palabra era'), findsOneWidget);
    await tester.tap(find.text('Otra palabra'));
    await tester.pumpAndSettle();
    expect(find.byType(LetterKey), findsNWidgets(27));
  });
}
