import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/app/app.dart';
import 'package:hangman/data/repositories/sound_repository.dart';
import 'package:hangman/domain/models/word.dart';
import 'package:hangman/ui/core/theme/app_theme_style.dart';
import 'package:hangman/ui/core/view_models/locale_view_model.dart';
import 'package:hangman/ui/core/view_models/sound_view_model.dart';
import 'package:hangman/ui/core/view_models/theme_view_model.dart';
import 'package:hangman/ui/core/widgets/block_pressable.dart';
import 'package:hangman/ui/core/widgets/theme_button.dart';
import 'package:material_ui/material_ui.dart';

import '../fakes/fake_word_repository.dart';
import '../helpers/fake_sound_effect_player.dart';
import '../helpers/test_app.dart';

/// A scroll view clips at its edges once its content overflows: every one has
/// to leave room for the shadow Cómic casts to the right.
void main() {
  void expectShadowsInside(WidgetTester tester, String screen) {
    var checked = 0;
    for (final shadow in find.byKey(BlockPressable.shadowKey).evaluate()) {
      final scroll = shadow
          .findAncestorWidgetOfExactType<SingleChildScrollView>();
      if (scroll == null) continue;
      checked++;
      expect(
        tester.getRect(find.byElementPredicate((e) => e == shadow)).right,
        lessThanOrEqualTo(tester.getRect(find.byWidget(scroll)).right + 0.01),
        reason: screen,
      );
    }
    expect(checked, greaterThan(0), reason: screen);
  }

  testWidgets('no sideways shadow reaches past its scroll view', (
    tester,
  ) async {
    setWindowSize(tester, const Size(1180, 820));
    tester.platformDispatcher.localesTestValue = const [Locale('es')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);
    await tester.pumpWidget(
      App(
        localeViewModel: LocaleViewModel(),
        themeViewModel: ThemeViewModel()..selectStyle(AppThemeStyle.comic),
        soundViewModel: SoundViewModel(
          SoundRepository(FakeSoundEffectPlayer()),
        ),
        wordRepository: FakeWordRepository(const [
          Word(text: 'jirafa', category: 'Animales'),
        ]),
      ),
    );
    await tester.pumpAndSettle();
    Future<void> tap(Finder finder) async {
      await tester.tap(finder.hitTestable().first);
      await tester.pumpAndSettle();
    }

    expectShadowsInside(tester, 'home');
    await tap(find.byType(ThemeButton));
    expectShadowsInside(tester, 'theme panel');
    await tap(find.text('Listo'));
    await tap(find.text('1 jugador'));
    expectShadowsInside(tester, 'difficulty');
    await tap(find.text('Fácil'));
    expectShadowsInside(tester, 'game');
    await tap(find.text('Salir'));
    if (find.text('2 jugadores').evaluate().isEmpty) {
      await tap(find.text('Volver'));
    }
    await tap(find.text('2 jugadores'));
    expectShadowsInside(tester, '2 players setup');
    await tester.enterText(find.byType(TextField).at(0), 'Ana');
    await tester.enterText(find.byType(TextField).at(1), 'Luis');
    await tap(find.text('Empezar'));
    expectShadowsInside(tester, 'secret word');
    await tap(find.text('Salir'));
    expectShadowsInside(tester, 'exit dialog');
  });
}
