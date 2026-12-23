import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/data/repositories/sound_repository.dart';
import 'package:hangman/domain/models/difficulty.dart';
import 'package:hangman/domain/models/letter_state.dart';
import 'package:hangman/domain/models/sound_effect.dart';
import 'package:hangman/domain/models/word.dart';
import 'package:hangman/ui/core/theme/app_palette.dart';
import 'package:hangman/ui/core/widgets/block_button.dart';
import 'package:hangman/ui/core/widgets/hangman_mood.dart';
import 'package:hangman/ui/core/widgets/hangman_drawing.dart';
import 'package:hangman/ui/core/view_models/sound_view_model.dart';
import 'package:hangman/ui/one_player/widgets/game_screen.dart';
import 'package:hangman/ui/one_player/widgets/hint_button.dart';
import 'package:hangman/ui/one_player/widgets/hint_chip.dart';
import 'package:hangman/ui/core/widgets/letter_key.dart';
import 'package:hangman/ui/core/widgets/letter_keyboard.dart';
import 'package:hangman/ui/core/widgets/misses_left.dart';
import 'package:hangman/ui/core/widgets/word_slots.dart';
import 'package:hangman/ui/core/widgets/sound_toggle_button.dart';
import 'package:material_ui/material_ui.dart';

import '../../fakes/fake_word_repository.dart';
import '../../helpers/fake_sound_effect_player.dart';
import '../../helpers/announcements.dart';
import '../../helpers/devices.dart';
import '../../helpers/safe_area_matchers.dart';
import '../../helpers/test_app.dart';
import '../../helpers/themes.dart';

const oso = Word(text: 'oso', category: 'Animales');
const pan = Word(text: 'pan', category: 'Comida');
const nino = Word(text: 'niño', category: 'Personas');
const rompecabezas = Word(text: 'rompecabezas', category: 'Juguetes');
const compact = Size(390, 844);
const expanded = Size(1280, 800);

void main() {
  late List<String> events;
  late FakeWordRepository repository;

  Widget game({
    List<Word> words = const [oso, pan],
    Difficulty difficulty = Difficulty.easy,
    Locale locale = const Locale('es'),
    TextScaler textScaler = TextScaler.noScaling,
    int failuresLeft = 0,
    bool keepRepository = false,
    ThemeData? theme,
    SoundViewModel? sounds,
  }) {
    events = keepRepository ? events : [];
    if (!keepRepository) {
      repository = FakeWordRepository(words, failuresLeft: failuresLeft);
    }
    return testApp(
      locale: locale,
      textScaler: textScaler,
      theme: theme,
      sounds: sounds,
      GameScreen(
        repository: repository,
        difficulty: difficulty,
        onExit: () => events.add('exit'),
        onMenu: () => events.add('menu'),
      ),
    );
  }

  Finder key(String letter) =>
      find.byWidgetPredicate((w) => w is LetterKey && w.letter == letter);

  Future<void> tapKey(WidgetTester tester, String letter) async {
    await tester.ensureVisible(key(letter));
    await tester.tap(key(letter));
    await tester.pumpAndSettle();
  }

  Future<void> start(
    WidgetTester tester,
    Widget app, {
    Size size = compact,
  }) async {
    setWindowSize(tester, size);
    await tester.pumpWidget(app);
    await tester.pumpAndSettle();
  }

  group('a new game', () {
    testWidgets('shows slots, hint, misses left and the Spanish keyboard', (
      tester,
    ) async {
      await start(tester, game());

      expect(find.text('Pista: Animales'), findsOneWidget);
      expect(find.text('Te quedan 12 fallos'), findsOneWidget);
      expect(find.byType(LetterKey), findsNWidgets(27));
      expect(key('Ñ'), findsOneWidget);
      expect(
        tester.widget<HangmanDrawing>(find.byType(HangmanDrawing)).stage,
        0,
      );
      expect(repository.requests, [('es', Difficulty.easy)]);
    });

    testWidgets('the sound button is in the top bar', (tester) async {
      await start(tester, game());

      expect(find.byType(SoundToggleButton), findsOneWidget);
    });

    testWidgets('English keyboard has no Ñ', (tester) async {
      await start(tester, game(locale: const Locale('en')));

      expect(find.byType(LetterKey), findsNWidgets(26));
      expect(key('Ñ'), findsNothing);
      expect(repository.requests, [('en', Difficulty.easy)]);
    });

    testWidgets('hard games give no hint', (tester) async {
      await start(tester, game(difficulty: Difficulty.hard));

      expect(find.textContaining('Pista'), findsNothing);
      expect(find.text('Te quedan 6 fallos'), findsOneWidget);
    });

    testWidgets('keys are at least 48×48', (tester) async {
      await start(tester, game());

      final size = tester.getSize(key('A'));
      expect(size.width, greaterThanOrEqualTo(48));
      expect(size.height, greaterThanOrEqualTo(48));
    });
  });

  group('medium: the hint on request', () {
    Widget medium({
      List<Word> words = const [oso, pan],
      SoundViewModel? sounds,
    }) => game(words: words, difficulty: Difficulty.medium, sounds: sounds);

    testWidgets('starts without the category, offering the hint', (
      tester,
    ) async {
      await start(tester, medium());

      expect(find.textContaining('Pista:'), findsNothing);
      expect(find.text('Pista (−1 fallo)'), findsOneWidget);
      expect(find.text('Te quedan 9 fallos'), findsOneWidget);
    });

    testWidgets('taking it shows the category for a miss, heard and said', (
      tester,
    ) async {
      final player = FakeSoundEffectPlayer();
      final announcements = recordAnnouncements(tester);
      await start(
        tester,
        medium(sounds: SoundViewModel(SoundRepository(player))),
      );

      await tester.tap(find.byType(HintButton));
      await tester.pumpAndSettle();

      expect(find.text('Pista: Animales'), findsOneWidget);
      expect(find.byType(HintButton), findsNothing);
      expect(find.text('Te quedan 8 fallos'), findsOneWidget);
      final drawing = tester.widget<HangmanDrawing>(
        find.byType(HangmanDrawing),
      );
      expect(drawing.stage, greaterThan(0));
      expect(player.played, [SoundEffect.miss]);
      expect(announcements, ['Pista: Animales. Te quedan 8 fallos']);
    });

    testWidgets('with one miss left it is disabled and says why', (
      tester,
    ) async {
      await start(tester, medium());
      for (final letter in 'ABCDEFGH'.split('')) {
        await tapKey(tester, letter);
      }
      expect(find.text('Te queda 1 fallo'), findsOneWidget);

      expect(find.text('Te queda solo 1 fallo'), findsOneWidget);
      await tester.tap(find.byType(HintButton), warnIfMissed: false);
      await tester.pumpAndSettle();
      expect(find.byType(HintChip), findsNothing);
      expect(find.text('Te queda 1 fallo'), findsOneWidget);
    });

    testWidgets('gone once the word is over; the next word offers it again', (
      tester,
    ) async {
      await start(tester, medium());
      await tester.tap(find.byType(HintButton));
      await tester.pumpAndSettle();
      await tapKey(tester, 'O');
      await tapKey(tester, 'S');
      expect(find.byType(HintButton), findsNothing);
      expect(find.byType(HintChip), findsNothing);

      await tester.tap(find.text('Otra palabra'));
      await tester.pumpAndSettle();

      expect(find.byType(HintButton), findsOneWidget);
      expect(find.byType(HintChip), findsNothing);
    });

    testWidgets('from the keyboard: Tab, Enter, then letters still play', (
      tester,
    ) async {
      await start(tester, medium());

      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pumpAndSettle();
      final focused = FocusManager.instance.primaryFocus!.context!;
      expect(
        find.ancestor(
          of: find.byWidgetPredicate((w) => identical(w, focused.widget)),
          matching: find.byType(HintButton),
        ),
        findsOneWidget,
        reason: 'the hint button has the focus',
      );
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      expect(find.text('Pista: Animales'), findsOneWidget);

      await tester.sendKeyEvent(LogicalKeyboardKey.keyO);
      await tester.pumpAndSettle();

      expect(
        tester.widget<LetterKey>(key('O')).state,
        isNot(LetterState.untried),
      );
    });

    testWidgets('easy shows the category and no button', (tester) async {
      await start(tester, game());

      expect(find.text('Pista: Animales'), findsOneWidget);
      expect(find.byType(HintButton), findsNothing);
    });

    testWidgets('hard shows neither', (tester) async {
      await start(tester, game(difficulty: Difficulty.hard));

      expect(find.byType(HintChip), findsNothing);
      expect(find.byType(HintButton), findsNothing);
    });

    for (final (name, phone) in [
      ('portrait', iPhonePortrait),
      ('landscape', iPhoneLandscape),
    ]) {
      const twelve = Word(
        text: 'rompecabezas',
        category: 'Ropa y complementos',
      );

      testWidgets('iPhone 16 $name: fits with the button and with the chip', (
        tester,
      ) async {
        setPhone(tester, phone.$1, phone.$2);
        await tester.pumpWidget(medium(words: const [twelve]));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        expectNoScroll(tester);
        expectControlsInside(tester, phone.$1, phone.$2);

        await tester.tap(find.byType(HintButton));
        await tester.pumpAndSettle();
        expect(find.text('Pista: Ropa y complementos'), findsOneWidget);
        expect(tester.takeException(), isNull);
        expectNoScroll(tester);
        expectControlsInside(tester, phone.$1, phone.$2);
      });

      for (final (themeName, theme) in [...allThemes]) {
        testWidgets('iPhone 16 $name $themeName: meets the a11y guidelines', (
          tester,
        ) async {
          setPhone(tester, phone.$1, phone.$2);
          await tester.pumpWidget(
            game(difficulty: Difficulty.medium, theme: theme),
          );
          await tester.pumpAndSettle();

          await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
          await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
          await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
          await expectLater(tester, meetsGuideline(textContrastGuideline));
        });
      }
    }

    testWidgets('text at 200% does not overflow, button or chip', (
      tester,
    ) async {
      setWindowSize(tester, compact);
      await tester.pumpWidget(
        game(
          difficulty: Difficulty.medium,
          textScaler: const TextScaler.linear(2),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      await tester.ensureVisible(find.byType(HintButton));
      await tester.tap(find.byType(HintButton));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  });

  group('the longest category names', () {
    for (final (language, category, hint) in [
      ('es', 'Ropa y complementos', 'Pista: Ropa y complementos'),
      ('en', 'Clothes and accessories', 'Hint: Clothes and accessories'),
    ]) {
      for (final (themeName, theme) in layoutThemes) {
        testWidgets('$language $themeName: the chip fits every viewport', (
          tester,
        ) async {
          for (final (device, size, padding) in supportedDevices) {
            setPhone(tester, size, padding);
            await tester.pumpWidget(
              game(
                words: [Word(text: 'rompecabezas', category: category)],
                locale: Locale(language),
                theme: theme,
              ),
            );
            await tester.pumpAndSettle();

            expect(find.text(hint), findsOneWidget, reason: device);
            expect(tester.takeException(), isNull, reason: device);
            expectNoScroll(tester);
            expectControlsInside(tester, size, padding);
          }
        });
      }
    }
  });

  group('board layout', () {
    testWidgets('the misses count uses tabular figures', (tester) async {
      await start(tester, game());

      final count = tester.widget<Text>(find.text('Te quedan 12 fallos'));
      expect(count.style!.fontFeatures, [const FontFeature.tabularFigures()]);
    });

    testWidgets('expanded: 32 px page margin inside the 1100 cap', (
      tester,
    ) async {
      await start(tester, game(), size: expanded);

      final exit = tester.getRect(find.text('Salir'));
      final arrow = tester.getRect(find.byIcon(Icons.arrow_back_rounded));
      expect(arrow.left, lessThan(exit.left));
      final button = tester.getRect(find.byType(TextButton));
      expect(button.left, (expanded.width - 1100) / 2 + 32);
    });
  });

  group('guessing', () {
    testWidgets('a hit reveals the letter and marks the key', (tester) async {
      await start(tester, game());

      await tapKey(tester, 'O');

      expect(find.text('O'), findsNWidgets(3)); // two slots + the key
      expect(
        tester.getSemantics(key('O')),
        isSemantics(
          label: 'O',
          value: 'acierto',
          isButton: true,
          hasEnabledState: true,
          isEnabled: false,
        ),
      );
    });

    testWidgets('a miss draws, counts and marks the key', (tester) async {
      await start(tester, game());

      await tapKey(tester, 'Z');

      expect(find.text('Te quedan 11 fallos'), findsOneWidget);
      expect(
        tester.widget<HangmanDrawing>(find.byType(HangmanDrawing)).stage,
        1,
      );
      expect(tester.getSemantics(key('Z')).value, 'fallo');
    });

    testWidgets('the physical keyboard guesses too', (tester) async {
      await start(tester, game());

      await tester.sendKeyEvent(LogicalKeyboardKey.keyO);
      await tester.pumpAndSettle();

      expect(tester.getSemantics(key('O')).value, 'acierto');
    });

    testWidgets('Ñ is its own key', (tester) async {
      await start(tester, game(words: [nino]));

      await tapKey(tester, 'N');
      expect(find.text('Ñ'), findsOneWidget); // only the key

      await tapKey(tester, 'Ñ');
      expect(find.text('Ñ'), findsNWidgets(2));
    });

    testWidgets('announces each result to screen readers', (tester) async {
      final announcements = recordAnnouncements(tester);
      await start(tester, game());

      await tapKey(tester, 'O');
      await tapKey(tester, 'Z');

      expect(announcements, [
        '¡Bien! La O está 2 veces',
        'La Z no está. Te quedan 11 fallos',
      ]);
    });

    testWidgets('a letter off the on-screen keyboard is ignored', (
      tester,
    ) async {
      await start(
        tester,
        game(
          words: const [Word(text: 'cat', category: 'Animals')],
          locale: const Locale('en'),
        ),
      );

      await tester.sendKeyEvent(LogicalKeyboardKey.keyN, character: 'ñ');
      await tester.pumpAndSettle();

      expect(find.text('12 misses left'), findsOneWidget);
    });

    testWidgets('the word is read as slots and letters', (tester) async {
      final handle = tester.ensureSemantics();
      await start(tester, game());

      await tapKey(tester, 'O');

      expect(
        find.bySemanticsLabel('Palabra de 3 letras: O, hueco, O'),
        findsOneWidget,
      );
      handle.dispose();
    });
  });

  group('end of game', () {
    testWidgets('winning shows the word and focuses Another word', (
      tester,
    ) async {
      await start(tester, game());

      await tapKey(tester, 'O');
      await tapKey(tester, 'S');

      expect(find.text('¡Muy bien!'), findsOneWidget);
      expect(find.text('La palabra era OSO'), findsOneWidget);
      expect(find.byType(LetterKey), findsNothing);
      final focused = FocusManager.instance.primaryFocus!.context!;
      expect(
        find.descendant(
          of: find.byWidget(focused.widget),
          matching: find.text('Otra palabra'),
        ),
        findsOneWidget,
      );
    });

    testWidgets('winning and losing are announced with the word', (
      tester,
    ) async {
      final announcements = recordAnnouncements(tester);
      await start(tester, game(difficulty: Difficulty.hard));

      await tapKey(tester, 'O');
      await tapKey(tester, 'S');
      expect(announcements.last, '¡Muy bien! La palabra era OSO');

      await tester.tap(find.text('Otra palabra'));
      await tester.pumpAndSettle();
      for (final letter in 'BCDEFG'.split('')) {
        await tapKey(tester, letter);
      }
      expect(announcements.last, '¡Casi! La palabra era PAN');
    });

    testWidgets('Another word starts a new game of the same difficulty', (
      tester,
    ) async {
      await start(tester, game());
      await tapKey(tester, 'O');
      await tapKey(tester, 'S');

      await tester.tap(find.text('Otra palabra'));
      await tester.pumpAndSettle();

      expect(find.text('Pista: Comida'), findsOneWidget);
      expect(find.byType(LetterKey), findsNWidgets(27));
      expect(repository.requests.last, ('es', Difficulty.easy));
    });

    testWidgets('losing is kind: sleepy face and the word', (tester) async {
      await start(tester, game(difficulty: Difficulty.hard));

      for (final letter in 'ABCDEF'.split('')) {
        await tapKey(tester, letter);
      }

      expect(find.text('¡Casi!'), findsOneWidget);
      expect(find.text('La palabra era OSO'), findsOneWidget);
      final drawing = tester.widget<HangmanDrawing>(
        find.byType(HangmanDrawing),
      );
      expect((drawing.stage, drawing.mood), (12, HangmanMood.sleepy));
    });

    testWidgets('Another word leads in pink; Menu is the quiet one', (
      tester,
    ) async {
      await start(tester, game());
      await tapKey(tester, 'O');
      await tapKey(tester, 'S');

      BlockButton button(String label) => tester.widget<BlockButton>(
        find.ancestor(of: find.text(label), matching: find.byType(BlockButton)),
      );
      expect(button('Otra palabra').color, AppPalette.light.accent);
      expect(button('Menú').color, isNull);
    });

    testWidgets('Menu leaves the game', (tester) async {
      await start(tester, game());
      await tapKey(tester, 'O');
      await tapKey(tester, 'S');

      await tester.tap(find.text('Menú'));

      expect(events, ['menu']);
    });
  });

  testWidgets('Exit goes back without asking', (tester) async {
    await start(tester, game());

    await tester.tap(find.text('Salir'));

    expect(events, ['exit']);
  });

  testWidgets('a word-list error offers Retry', (tester) async {
    await start(tester, game(failuresLeft: 1));

    expect(
      find.text('¡Uy! No hemos podido traer las palabras.'),
      findsOneWidget,
    );
    await tester.tap(find.text('Reintentar'));
    await tester.pumpAndSettle();

    expect(find.byType(LetterKey), findsNWidgets(27));
  });

  testWidgets('changing language keeps the word, keyboard and hint', (
    tester,
  ) async {
    await start(tester, game());
    await tapKey(tester, 'O');

    await tester.pumpWidget(
      game(locale: const Locale('en'), keepRepository: true),
    );
    await tester.pumpAndSettle();

    expect(find.text('Exit'), findsOneWidget);
    expect(find.text('Hint: Animales'), findsOneWidget);
    expect(key('Ñ'), findsOneWidget);
    expect(tester.getSemantics(key('O')).value, 'correct');
    expect(repository.requests, [('es', Difficulty.easy)]);
  });

  testWidgets('medium: a hint already paid for survives a language change', (
    tester,
  ) async {
    await start(tester, game(difficulty: Difficulty.medium));
    await tester.tap(find.byType(HintButton));
    await tester.pumpAndSettle();
    expect(find.text('Te quedan 8 fallos'), findsOneWidget);

    await tester.pumpWidget(
      game(
        difficulty: Difficulty.medium,
        locale: const Locale('en'),
        keepRepository: true,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Hint: Animales'), findsOneWidget);
    expect(find.byType(HintButton), findsNothing);
    expect(find.text('8 misses left'), findsOneWidget);
    expect(repository.requests, [('es', Difficulty.medium)]);
  });

  for (final (name, size) in [('compact', compact), ('expanded', expanded)]) {
    testWidgets('$name: meets the a11y guidelines', (tester) async {
      await start(tester, game(), size: size);
      await tapKey(tester, 'O');
      await tapKey(tester, 'Z');

      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      await expectLater(tester, meetsGuideline(textContrastGuideline));
    });

    testWidgets('$name: text at 200% does not overflow', (tester) async {
      await start(
        tester,
        game(textScaler: const TextScaler.linear(2)),
        size: size,
      );

      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('expanded: Exit on the left, misses left above the word', (
    tester,
  ) async {
    await start(tester, game(), size: expanded);

    expect(
      tester.getCenter(find.text('Salir')).dx,
      lessThan(expanded.width / 3),
    );
    final misses = tester.getRect(find.byType(MissesLeft));
    expect(
      misses.left,
      greaterThanOrEqualTo(tester.getRect(find.byType(HangmanDrawing)).right),
    );
    expect(
      misses.bottom,
      lessThanOrEqualTo(tester.getRect(find.byType(WordSlots)).top),
    );
  });

  testWidgets('expanded: drawing beside the game', (tester) async {
    await start(tester, game(), size: expanded);

    final drawing = tester.getRect(find.byType(HangmanDrawing));
    final keyboardKey = tester.getRect(key('A'));
    expect(drawing.right, lessThanOrEqualTo(keyboardKey.left));
  });

  testWidgets('compact: no horizontal overflow with 12 letters', (
    tester,
  ) async {
    await start(
      tester,
      game(
        words: const [Word(text: 'rompecabezas', category: 'Juguetes')],
      ),
    );

    expect(tester.takeException(), isNull);
  });

  for (final (name, phone) in [
    ('portrait', iPhonePortrait),
    ('landscape', iPhoneLandscape),
  ]) {
    testWidgets('iPhone 16 $name: no control under the system UI', (
      tester,
    ) async {
      setPhone(tester, phone.$1, phone.$2);
      await tester.pumpWidget(game());
      await tester.pumpAndSettle();
      expectControlsInside(tester, phone.$1, phone.$2);
    });

    testWidgets('iPhone 16 $name: the load error stays clear of it too', (
      tester,
    ) async {
      setPhone(tester, phone.$1, phone.$2);
      await tester.pumpWidget(game(failuresLeft: 1));
      await tester.pumpAndSettle();
      expect(find.text('Reintentar'), findsOneWidget);
      expectControlsInside(tester, phone.$1, phone.$2);
    });
  }

  group('on an iPhone 16', () {
    const twelve = Word(text: 'rompecabezas', category: 'Juguetes');

    Future<void> startPhone(
      WidgetTester tester,
      (Size, EdgeInsets) phone, {
      List<Word> words = const [twelve],
      ThemeData? theme,
    }) async {
      setPhone(tester, phone.$1, phone.$2);
      await tester.pumpWidget(game(words: words, theme: theme));
      await tester.pumpAndSettle();
    }

    Rect rectOf(WidgetTester tester, Type type) =>
        tester.getRect(find.byType(type));

    for (final (name, phone) in [
      ('portrait', iPhonePortrait),
      ('landscape', iPhoneLandscape),
    ]) {
      testWidgets('$name: a 12-letter game fits without scrolling', (
        tester,
      ) async {
        await startPhone(tester, phone);

        expect(tester.takeException(), isNull);
        expectNoScroll(tester);
        final window = Offset.zero & phone.$1;
        for (final finder in [
          find.text('Salir'),
          find.byType(MissesLeft),
          find.byType(HangmanDrawing),
          find.byType(WordSlots),
          key('A'),
          key('Z'),
        ]) {
          final rect = tester.getRect(finder);
          expect(
            window.contains(rect.topLeft) && window.contains(rect.bottomRight),
            isTrue,
            reason: '$finder at $rect',
          );
        }
        expectControlsInside(tester, phone.$1, phone.$2);
      });

      for (final (themeName, theme) in [...allThemes]) {
        testWidgets('$name $themeName: meets the a11y guidelines', (
          tester,
        ) async {
          await startPhone(tester, phone, words: const [oso], theme: theme);
          await tapKey(tester, 'O');
          await tapKey(tester, 'Z');

          await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
          await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
          await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
          await expectLater(tester, meetsGuideline(textContrastGuideline));
        });
      }
    }

    testWidgets('portrait: bar, misses, drawing, word and keyboard, in order', (
      tester,
    ) async {
      await startPhone(tester, iPhonePortrait);

      final bar = tester.getRect(find.byType(SoundToggleButton));
      final misses = rectOf(tester, MissesLeft);
      final drawing = rectOf(tester, HangmanDrawing);
      final word = rectOf(tester, WordSlots);
      final keyboard = rectOf(tester, LetterKeyboard);
      expect(misses.top, greaterThanOrEqualTo(bar.bottom));
      expect(drawing.top, greaterThanOrEqualTo(misses.bottom));
      expect(word.top, greaterThanOrEqualTo(drawing.bottom));
      expect(keyboard.top, greaterThanOrEqualTo(word.bottom));
      // The drawing takes the room that is left: a big share of the screen.
      expect(drawing.height, greaterThan(250));
    });

    testWidgets('portrait: the hint is a chip in the bar', (tester) async {
      await startPhone(tester, iPhonePortrait);

      final hint = tester.getCenter(find.text('Pista: Juguetes'));
      final sound = tester.getCenter(find.byType(SoundToggleButton));
      expect((hint.dy - sound.dy).abs(), lessThan(4));
    });

    testWidgets('portrait: a 7-column keyboard', (tester) async {
      await startPhone(tester, iPhonePortrait);

      final top = tester.getRect(key('A')).top;
      expect(tester.getRect(key('G')).top, top);
      expect(tester.getRect(key('H')).top, greaterThan(top));
    });

    testWidgets('landscape: drawing on the left, word and keyboard right', (
      tester,
    ) async {
      await startPhone(tester, iPhoneLandscape);

      final drawing = rectOf(tester, HangmanDrawing);
      expect(
        drawing.right,
        lessThanOrEqualTo(rectOf(tester, LetterKeyboard).left),
      );
      expect(drawing.right, lessThanOrEqualTo(rectOf(tester, WordSlots).left));
      expect(
        rectOf(tester, MissesLeft).bottom,
        lessThanOrEqualTo(rectOf(tester, WordSlots).top),
      );
    });

    testWidgets('portrait: the end of a word fits, buttons in the thumb zone', (
      tester,
    ) async {
      await startPhone(tester, iPhonePortrait, words: const [oso]);
      await tapKey(tester, 'O');
      await tapKey(tester, 'S');

      expect(tester.takeException(), isNull);
      expectNoScroll(tester);
      final menu = tester.getRect(find.text('Menú'));
      expect(menu.bottom, greaterThan(iPhonePortrait.$1.height * 0.75));
      expectControlsInside(tester, iPhonePortrait.$1, iPhonePortrait.$2);
    });

    testWidgets('landscape: the end of a word fits, buttons side by side', (
      tester,
    ) async {
      await startPhone(
        tester,
        iPhoneLandscape,
        words: const [Word(text: 'tortilla', category: 'Comida')],
      );
      for (final letter in 'BCDFGHJKMNPQ'.split('')) {
        await tapKey(tester, letter);
      }
      expect(find.text('¡Casi!'), findsOneWidget);

      expect(tester.takeException(), isNull);
      expectNoScroll(tester);
      final another = tester.getRect(find.text('Otra palabra'));
      final menu = tester.getRect(find.text('Menú'));
      expect(menu.center.dy, closeTo(another.center.dy, 1));
      expectControlsInside(tester, iPhoneLandscape.$1, iPhoneLandscape.$2);
    });
  });

  group('small screens scroll instead of cutting keys off', () {
    for (final size in [const Size(320, 568), const Size(320, 640)]) {
      testWidgets('${size.width.toInt()}×${size.height.toInt()}: '
          'no overflow and the last key can be reached', (tester) async {
        await start(tester, game(), size: size);

        expect(tester.takeException(), isNull);
        await tester.ensureVisible(key('Z'));
        await tester.pumpAndSettle();
        await tester.tap(key('Z'));
        await tester.pumpAndSettle();
        expect(find.text('Te quedan 11 fallos'), findsOneWidget);
      });
    }

    testWidgets('a roomy phone still fills the screen without scrolling', (
      tester,
    ) async {
      await start(tester, game());
      expectNoScroll(tester);
    });
  });

  group('in the supported range', () {
    Future<void> open(WidgetTester tester, Device device, Widget app) async {
      setPhone(tester, device.$2, device.$3);
      await tester.pumpWidget(app);
      await tester.pumpAndSettle();
    }

    void expectFits(WidgetTester tester, Device device) {
      expect(tester.takeException(), isNull);
      expectNoScroll(tester);
      expectControlsInside(tester, device.$2, device.$3);
    }

    for (final (layoutName, layoutTheme) in layoutThemes) {
      for (final device in supportedDevices) {
        final name = '$layoutName ${device.$1}';

        testWidgets('$name: easy, a 12-letter word, fits', (tester) async {
          await open(
            tester,
            device,
            game(theme: layoutTheme, words: const [rompecabezas]),
          );
          expect(find.text('Pista: Juguetes'), findsOneWidget);
          expectFits(tester, device);
        });

        testWidgets('$name: medium fits before and after the hint', (
          tester,
        ) async {
          await open(
            tester,
            device,
            game(
              theme: layoutTheme,
              words: const [rompecabezas],
              difficulty: Difficulty.medium,
            ),
          );
          expectFits(tester, device);

          await tester.tap(find.byType(HintButton));
          await tester.pumpAndSettle();
          expect(find.text('Pista: Juguetes'), findsOneWidget);
          expectFits(tester, device);
        });

        testWidgets('$name: hard, lost, the end panel fits', (tester) async {
          await open(
            tester,
            device,
            game(
              theme: layoutTheme,
              words: const [rompecabezas],
              difficulty: Difficulty.hard,
            ),
          );
          expectFits(tester, device);
          for (final letter in 'DFGHIJ'.split('')) {
            await tapKey(tester, letter);
          }

          expect(find.byType(LetterKeyboard), findsNothing);
          expectFits(tester, device);
        });

        testWidgets('$name: won, the end panel fits', (tester) async {
          await open(
            tester,
            device,
            game(theme: layoutTheme, words: const [rompecabezas]),
          );
          for (final letter in 'ROMPECABZS'.split('')) {
            await tapKey(tester, letter);
          }

          expect(find.byType(LetterKeyboard), findsNothing);
          expectFits(tester, device);
        });

        testWidgets('$name: in English, fits', (tester) async {
          await open(
            tester,
            device,
            game(
              theme: layoutTheme,
              words: const [rompecabezas],
              locale: const Locale('en'),
            ),
          );
          expect(find.byType(LetterKey), findsNWidgets(26));
          expectFits(tester, device);
        });
      }
    }

    testWidgets('iPhone 16: keys and misses left as before', (tester) async {
      setPhone(tester, iPhonePortrait.$1, iPhonePortrait.$2);
      await tester.pumpWidget(game(words: const [rompecabezas]));
      await tester.pumpAndSettle();

      final face = tester.getRect(
        find.descendant(of: key('A'), matching: find.byType(FilledButton)),
      );
      // 393 - 2 × 12 margins = 369: 7 keys of 49 px, 4 px apart.
      expect(face.width, 49);
      expect(
        tester.getRect(find.byType(MissesLeft)).top,
        greaterThanOrEqualTo(
          tester.getRect(find.byType(SoundToggleButton)).bottom,
        ),
      );
    });

    testWidgets('360×540: the drawing keeps 112 px or more', (tester) async {
      await open(
        tester,
        supportedPortrait.first,
        game(words: const [rompecabezas], difficulty: Difficulty.medium),
      );
      await tester.tap(find.byType(HintButton));
      await tester.pumpAndSettle();

      expect(
        tester.getSize(find.byType(HangmanDrawing)).height,
        greaterThanOrEqualTo(112),
      );
    });

    for (final device in [supportedPortrait.first, supportedLandscape.first]) {
      for (final (themeName, theme) in [...allThemes]) {
        testWidgets('${device.$1} $themeName: meets the a11y guidelines', (
          tester,
        ) async {
          await open(
            tester,
            device,
            game(
              words: const [rompecabezas],
              difficulty: Difficulty.medium,
              theme: theme,
            ),
          );

          await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
          await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
          await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
          await expectLater(tester, meetsGuideline(textContrastGuideline));
        });
      }
    }

    testWidgets('360×540 with text at 200 %: no overflow', (tester) async {
      await open(
        tester,
        supportedPortrait.first,
        game(
          words: const [rompecabezas],
          difficulty: Difficulty.medium,
          textScaler: const TextScaler.linear(2),
        ),
      );

      expect(tester.takeException(), isNull);
    });

    for (final (layoutName, layoutTheme) in layoutThemes) {
      for (final device in belowRange) {
        testWidgets('$layoutName ${device.$1}, below the range: no overflow', (
          tester,
        ) async {
          await open(
            tester,
            device,
            game(theme: layoutTheme, words: const [rompecabezas]),
          );

          expect(tester.takeException(), isNull);
        });
      }
    }
  });
}
