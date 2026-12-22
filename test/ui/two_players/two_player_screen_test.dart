import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/data/repositories/sound_repository.dart';
import 'package:hangman/domain/models/sound_effect.dart';
import 'package:hangman/domain/models/two_player_match.dart';
import 'package:hangman/ui/core/widgets/block_button.dart';
import 'package:hangman/ui/core/widgets/block_panel.dart';
import 'package:hangman/ui/two_players/widgets/exit_match_dialog.dart';
import 'package:hangman/ui/core/widgets/letter_key.dart';
import 'package:hangman/ui/two_players/widgets/score_card.dart';
import 'package:hangman/ui/two_players/widgets/scoreboard.dart';
import 'package:hangman/ui/core/widgets/hangman_drawing.dart';
import 'package:hangman/ui/two_players/widgets/two_player_screen.dart';
import 'package:hangman/ui/core/view_models/sound_view_model.dart';
import 'package:hangman/ui/core/widgets/sound_toggle_button.dart';
import 'package:hangman/ui/core/theme/app_palette.dart';
import 'package:hangman/ui/core/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/announcements.dart';
import '../../helpers/devices.dart';
import '../../helpers/fake_sound_effect_player.dart';
import '../../helpers/safe_area_matchers.dart';
import '../../helpers/test_app.dart';
import '../../helpers/themes.dart';

const compact = Size(390, 844);
const expanded = Size(1280, 800);

void main() {
  late List<String> events;
  late FakeSoundEffectPlayer player;

  Widget screen({
    String first = 'Ana',
    String second = 'Leo',
    int target = 3,
    Locale locale = const Locale('es'),
    TextScaler textScaler = TextScaler.noScaling,
    ThemeData? theme,
  }) {
    events = [];
    player = FakeSoundEffectPlayer();
    return testApp(
      locale: locale,
      textScaler: textScaler,
      theme: theme,
      sounds: SoundViewModel(SoundRepository(player)),
      TwoPlayerScreen(
        match: TwoPlayerMatch(
          firstName: first,
          secondName: second,
          target: target,
        ),
        onExit: () => events.add('exit'),
        onMenu: () => events.add('menu'),
      ),
    );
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

  Finder key(String letter) =>
      find.byWidgetPredicate((w) => w is LetterKey && w.letter == letter);

  Future<void> write(WidgetTester tester, String word) async {
    await tester.enterText(find.byType(TextField), word);
    await tester.ensureVisible(find.text('Listo'));
    await tester.tap(find.text('Listo'));
    await tester.pumpAndSettle();
  }

  Future<void> ready(WidgetTester tester) async {
    await tester.ensureVisible(find.text('Estoy listo/a'));
    await tester.tap(find.text('Estoy listo/a'));
    await tester.pumpAndSettle();
  }

  Future<void> guess(WidgetTester tester, String letters) async {
    for (final letter in letters.split('')) {
      await tester.ensureVisible(key(letter));
      await tester.tap(key(letter));
      await tester.pumpAndSettle();
    }
  }

  /// Plays one word: Leo guesses Ana's words, Ana fails Leo's.
  Future<void> leoScores(
    WidgetTester tester, {
    required bool leoGuesses,
  }) async {
    await write(tester, 'osos');
    await ready(tester);
    await guess(tester, leoGuesses ? 'OS' : 'ABCDEFGHIJ');
  }

  bool hasFocus(WidgetTester tester, String text) {
    final focused = FocusManager.instance.primaryFocus?.context;
    if (focused == null) return false;
    return find
        .descendant(
          of: find.byWidget(focused.widget),
          matching: find.text(text),
        )
        .evaluate()
        .isNotEmpty;
  }

  group('writing', () {
    testWidgets('a hidden field for the writer, with show and hide', (
      tester,
    ) async {
      await start(tester, screen());

      expect(find.text('Ana, escribe una palabra secreta'), findsOneWidget);
      EditableText editable() =>
          tester.widget<EditableText>(find.byType(EditableText));
      expect(editable().obscureText, isTrue);
      expect(editable().autocorrect, isFalse);
      expect(editable().enableSuggestions, isFalse);
      expect(
        editable().autofillHints,
        isNull,
        reason: 'no password manager may save or fill the secret word',
      );
      expect(editable().focusNode.hasFocus, isTrue);

      await tester.tap(find.byTooltip('Mostrar palabra'));
      await tester.pump();
      expect(editable().obscureText, isFalse);

      await tester.tap(find.byTooltip('Ocultar palabra'));
      await tester.pump();
      expect(editable().obscureText, isTrue);
    });

    testWidgets('blank names become Player 1 and 2', (tester) async {
      await start(tester, screen(first: '', second: ' '));

      expect(
        find.text('Jugador 1, escribe una palabra secreta'),
        findsOneWidget,
      );
      await write(tester, 'osos');
      expect(find.text('Pasa el dispositivo a Jugador 2'), findsOneWidget);
    });

    testWidgets('invalid words show and announce a concrete error', (
      tester,
    ) async {
      final announcements = recordAnnouncements(tester);
      await start(tester, screen());

      for (final (word, error) in [
        ('', 'Escribe una palabra.'),
        (
          'gato 2',
          'Usa solo letras del teclado, sin espacios, números ni símbolos.',
        ),
        ('sol', 'Tiene que tener al menos 4 letras.'),
        ('hipopotamosss', 'Puede tener 12 letras como mucho.'),
      ]) {
        await write(tester, word);
        expect(find.text(error), findsOneWidget, reason: word);
        expect(announcements.last, error);
        expect(find.text('Ana, escribe una palabra secreta'), findsOneWidget);
      }
    });

    testWidgets('Enter submits the word', (tester) async {
      await start(tester, screen());

      await tester.enterText(find.byType(TextField), 'osos');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pumpAndSettle();

      expect(find.text('Pasa el dispositivo a Leo'), findsOneWidget);
    });
  });

  testWidgets('hand-off hides the word and focuses I am ready', (tester) async {
    await start(tester, screen());

    await write(tester, 'osos');

    expect(find.text('Pasa el dispositivo a Leo'), findsOneWidget);
    expect(find.textContaining('osos'), findsNothing);
    expect(find.textContaining('OSOS'), findsNothing);
    expect(hasFocus(tester, 'Estoy listo/a'), isTrue);
  });

  testWidgets('guessing: board with 10 misses, no hint, and the scoreboard', (
    tester,
  ) async {
    await start(tester, screen());
    await write(tester, 'osos');
    await ready(tester);

    expect(find.text('Te quedan 10 fallos'), findsOneWidget);
    expect(find.textContaining('Pista'), findsNothing);
    expect(find.byType(LetterKey), findsNWidgets(27));
    expect(find.text('Ana'), findsOneWidget);
    expect(find.text('Leo'), findsOneWidget);
    expect(find.text('A 3 puntos'), findsOneWidget);
    expect(
      find.bySemanticsLabel(RegExp(r'^Leo: 0 puntos, adivina$')),
      findsOneWidget,
    );
    expect(find.bySemanticsLabel(RegExp(r'^Ana: 0 puntos$')), findsOneWidget);
  });

  testWidgets('a guessed word: point for the guesser, then roles swap', (
    tester,
  ) async {
    final announcements = recordAnnouncements(tester);
    await start(tester, screen());

    await leoScores(tester, leoGuesses: true);

    expect(find.text('¡Leo lo ha adivinado!'), findsOneWidget);
    expect(find.text('Punto para Leo'), findsOneWidget);
    expect(find.text('La palabra era OSOS'), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp(r'^Leo: 1 punto')), findsOneWidget);
    expect(announcements.last, 'Punto para Leo. Ana 0, Leo 1');
    expect(hasFocus(tester, 'Siguiente ronda'), isTrue);

    await tester.tap(find.text('Siguiente ronda'));
    await tester.pumpAndSettle();
    expect(find.text('Leo, escribe una palabra secreta'), findsOneWidget);
    expect(
      tester.widget<EditableText>(find.byType(EditableText)).focusNode.hasFocus,
      isTrue,
      reason: 'keyboard users write the next word straight away',
    );
  });

  testWidgets('a failed word: point for the writer', (tester) async {
    await start(tester, screen());

    await leoScores(tester, leoGuesses: true);
    await tester.tap(find.text('Siguiente ronda'));
    await tester.pumpAndSettle();
    await leoScores(tester, leoGuesses: false);

    expect(find.text('¡Ana no lo ha adivinado!'), findsOneWidget);
    expect(find.text('Punto para Leo'), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp(r'^Leo: 2 puntos')), findsOneWidget);
  });

  testWidgets('reaching the target: winner, rematch and menu', (tester) async {
    final announcements = recordAnnouncements(tester);
    await start(tester, screen(target: 3));

    for (final leoGuesses in [true, false, true]) {
      await leoScores(tester, leoGuesses: leoGuesses);
      if (find.text('Siguiente ronda').evaluate().isNotEmpty) {
        await tester.tap(find.text('Siguiente ronda'));
        await tester.pumpAndSettle();
      }
    }

    expect(find.text('¡Leo gana!'), findsOneWidget);
    expect(announcements.last, '¡Leo gana! La palabra era OSOS. Ana 0, Leo 3');
    expect(find.text('La palabra era OSOS'), findsOneWidget);
    expect(hasFocus(tester, 'Revancha'), isTrue);

    await tester.tap(find.text('Revancha'));
    await tester.pumpAndSettle();
    expect(find.text('Ana, escribe una palabra secreta'), findsOneWidget);

    await leoScores(tester, leoGuesses: true);
    expect(find.bySemanticsLabel(RegExp(r'^Leo: 1 punto')), findsOneWidget);
  });

  testWidgets('a match won on a failed word still shows that word', (
    tester,
  ) async {
    await start(tester, screen(target: 3));

    // Leo 1 (guessed), Leo 2 (Ana fails), Ana 1 (Leo fails), Leo 3 (Ana fails).
    for (final letters in ['OS', 'ABCDEFGHIJ', 'ABCDEFGHIJ', 'ABCDEFGHIJ']) {
      await write(tester, 'osos');
      await ready(tester);
      await guess(tester, letters);
      if (find.text('Siguiente ronda').evaluate().isNotEmpty) {
        await tester.tap(find.text('Siguiente ronda'));
        await tester.pumpAndSettle();
      }
    }

    expect(find.text('¡Leo gana!'), findsOneWidget);
    expect(find.text('La palabra era OSOS'), findsOneWidget);
  });

  testWidgets('rounds sound win or lose; the deciding one celebrates', (
    tester,
  ) async {
    await start(tester, screen(target: 3));

    for (final leoGuesses in [true, false]) {
      await leoScores(tester, leoGuesses: leoGuesses);
      expect(
        player.played.last,
        leoGuesses ? SoundEffect.win : SoundEffect.lose,
      );
      await tester.tap(find.text('Siguiente ronda'));
      await tester.pumpAndSettle();
    }
    await leoScores(tester, leoGuesses: true);

    expect(find.text('¡Leo gana!'), findsOneWidget);
    expect(player.played.last, SoundEffect.celebration);
    expect(
      player.played.where((s) => s != SoundEffect.hit && s != SoundEffect.miss),
      [SoundEffect.win, SoundEffect.lose, SoundEffect.celebration],
      reason: 'the celebration replaces the last word sound',
    );
  });

  testWidgets('the sound button is there in every phase', (tester) async {
    await start(tester, screen(target: 3));
    final sound = find.byType(SoundToggleButton);

    expect(sound, findsOneWidget, reason: 'writing');
    await write(tester, 'osos');
    expect(sound, findsOneWidget, reason: 'hand-off');
    await ready(tester);
    expect(sound, findsOneWidget, reason: 'guessing');
    await guess(tester, 'OS');
    expect(sound, findsOneWidget, reason: 'round over');

    for (final leoGuesses in [false, true]) {
      await tester.tap(find.text('Siguiente ronda'));
      await tester.pumpAndSettle();
      await leoScores(tester, leoGuesses: leoGuesses);
    }
    expect(find.text('¡Leo gana!'), findsOneWidget);
    expect(sound, findsOneWidget, reason: 'winner');
  });

  testWidgets('Menu after the match', (tester) async {
    await start(tester, screen(target: 3));
    for (final leoGuesses in [true, false, true]) {
      await leoScores(tester, leoGuesses: leoGuesses);
      if (find.text('Siguiente ronda').evaluate().isNotEmpty) {
        await tester.tap(find.text('Siguiente ronda'));
        await tester.pumpAndSettle();
      }
    }

    await tester.tap(find.text('Menú'));

    expect(events, ['menu']);
  });

  group('exit', () {
    testWidgets('asks first; Keep playing stays', (tester) async {
      await start(tester, screen());

      await tester.tap(find.text('Salir'));
      await tester.pumpAndSettle();
      expect(find.text('¿Salir de la partida?'), findsOneWidget);
      expect(find.text('Se perderá el marcador.'), findsOneWidget);
      expect(hasFocus(tester, 'Seguir jugando'), isTrue);

      await tester.tap(find.text('Seguir jugando'));
      await tester.pumpAndSettle();
      expect(events, isEmpty);
      expect(find.text('Ana, escribe una palabra secreta'), findsOneWidget);
    });

    testWidgets('confirming leaves, from any phase', (tester) async {
      await start(tester, screen());
      await write(tester, 'osos');
      await ready(tester);

      await tester.tap(find.text('Salir'));
      await tester.pumpAndSettle();
      await tester.tap(
        find.descendant(
          of: find.byType(ExitMatchDialog),
          matching: find.text('Salir'),
        ),
      );
      await tester.pumpAndSettle();

      expect(events, ['exit']);
    });

    testWidgets('a Bloques dialog on every platform', (tester) async {
      await start(tester, screen());

      await tester.tap(find.text('Salir'));
      await tester.pumpAndSettle();

      final dialog = find.byType(ExitMatchDialog);
      expect(
        find.descendant(of: dialog, matching: find.byType(BlockPanel)),
        findsOneWidget,
      );
      expect(
        find.descendant(of: dialog, matching: find.byType(BlockButton)),
        findsNWidgets(2),
      );
      expect(
        find.byWidgetPredicate(
          (w) => w.runtimeType.toString() == 'CupertinoAlertDialog',
        ),
        findsNothing,
      );
    }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));

    testWidgets('the dialog is opaque even with a translucent theme', (
      tester,
    ) async {
      setWindowSize(tester, compact);
      await tester.pumpWidget(
        testApp(
          theme: AppTheme.glassDark(),
          Builder(
            builder: (context) => Center(
              child: TextButton(
                onPressed: () => ExitMatchDialog.show(context),
                child: const Text('abrir'),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('abrir'));
      await tester.pumpAndSettle();

      final block = tester.widget<BlockPanel>(find.byType(BlockPanel));
      expect(block.color, AppPalette.glassDark.solidSurface);
    });

    testWidgets('closing it gives the focus back to Exit', (tester) async {
      await start(tester, screen());
      final exit = find.ancestor(
        of: find.text('Salir'),
        matching: find.byType(TextButton),
      );
      Focus.of(tester.element(find.text('Salir'))).requestFocus();
      await tester.pump();

      await tester.tap(exit);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Seguir jugando'));
      await tester.pumpAndSettle();

      expect(hasFocus(tester, 'Salir'), isTrue);
    });

    for (final (name, theme) in [...allThemes]) {
      testWidgets('$name: the dialog meets the a11y guidelines', (
        tester,
      ) async {
        setWindowSize(tester, compact);
        await tester.pumpWidget(
          testApp(
            theme: theme,
            Builder(
              builder: (context) => Center(
                child: TextButton(
                  onPressed: () => ExitMatchDialog.show(context),
                  child: const Text('abrir'),
                ),
              ),
            ),
          ),
        );
        await tester.tap(find.text('abrir'));
        await tester.pumpAndSettle();

        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        await expectLater(tester, meetsGuideline(textContrastGuideline));
      });
    }
  });

  testWidgets('changing language keeps the word keyboard until next word', (
    tester,
  ) async {
    await start(tester, screen());
    await write(tester, 'niño');
    await ready(tester);

    await tester.pumpWidget(screen(locale: const Locale('en')));
    await tester.pumpAndSettle();

    expect(find.text('Exit'), findsOneWidget);
    expect(key('Ñ'), findsOneWidget);
  });

  for (final (name, size) in [('compact', compact), ('expanded', expanded)]) {
    testWidgets('$name: meets the a11y guidelines while guessing', (
      tester,
    ) async {
      await start(tester, screen(), size: size);
      await write(tester, 'osos');
      await ready(tester);
      await guess(tester, 'OZ');

      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      await expectLater(tester, meetsGuideline(textContrastGuideline));
    });

    testWidgets('$name: every phase fits text at 200%', (tester) async {
      await start(
        tester,
        screen(textScaler: const TextScaler.linear(2), target: 3),
        size: size,
      );
      expect(tester.takeException(), isNull);
      for (final leoGuesses in [true, false, true]) {
        await write(tester, 'osos');
        expect(tester.takeException(), isNull);
        await ready(tester);
        expect(tester.takeException(), isNull);
        await guess(tester, leoGuesses ? 'OS' : 'ABCDEFGHIJ');
        expect(tester.takeException(), isNull);
        if (find.text('Siguiente ronda').evaluate().isNotEmpty) {
          await tester.ensureVisible(find.text('Siguiente ronda'));
          await tester.tap(find.text('Siguiente ronda'));
          await tester.pumpAndSettle();
        }
      }
      expect(find.text('¡Leo gana!'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  for (final (name, phone) in [
    ('portrait', iPhonePortrait),
    ('landscape', iPhoneLandscape),
  ]) {
    testWidgets('iPhone 16 $name: every phase stays clear of the system UI', (
      tester,
    ) async {
      setPhone(tester, phone.$1, phone.$2);
      await tester.pumpWidget(screen());
      await tester.pumpAndSettle();
      expectControlsInside(tester, phone.$1, phone.$2);

      await write(tester, 'sola');
      expectControlsInside(tester, phone.$1, phone.$2);

      await ready(tester);
      expectControlsInside(tester, phone.$1, phone.$2);

      await guess(tester, 'SOLA');
      expectControlsInside(tester, phone.$1, phone.$2);
    });
  }

  testWidgets('iPhone SE at 130 % text: guessing does not overflow', (
    tester,
  ) async {
    await start(
      tester,
      screen(textScaler: const TextScaler.linear(1.3)),
      size: const Size(375, 667),
    );
    await write(tester, 'osos');
    await ready(tester);

    expect(tester.takeException(), isNull);
    await tester.ensureVisible(key('Z'));
    expect(key('Z').hitTestable(), findsOneWidget);
  });

  testWidgets('score cards and the hand-off icon are still pieces', (
    tester,
  ) async {
    await start(tester, screen());
    await write(tester, 'osos');

    expect(
      find.ancestor(
        of: find.byIcon(Icons.swap_horiz_rounded),
        matching: find.byType(BlockPanel),
      ),
      findsOneWidget,
    );

    await ready(tester);
    for (final card in find.byType(ScoreCard).evaluate()) {
      expect(
        find.descendant(
          of: find.byElementPredicate((e) => e == card),
          matching: find.byType(BlockPanel),
        ),
        findsOneWidget,
      );
    }
    expect(find.byType(ScoreCard), findsNWidgets(2));
  });

  group('on an iPhone 16', () {
    Future<void> startPhone(
      WidgetTester tester,
      (Size, EdgeInsets) phone,
    ) async {
      setPhone(tester, phone.$1, phone.$2);
      await tester.pumpWidget(screen(target: 3));
      await tester.pumpAndSettle();
    }

    void expectFits(WidgetTester tester, (Size, EdgeInsets) phone) {
      expect(tester.takeException(), isNull);
      expectNoScroll(tester);
      expectControlsInside(tester, phone.$1, phone.$2);
    }

    for (final (name, phone) in [
      ('portrait', iPhonePortrait),
      ('landscape', iPhoneLandscape),
    ]) {
      testWidgets('$name: writing and hand-off fit without scrolling', (
        tester,
      ) async {
        await startPhone(tester, phone);
        expectFits(tester, phone);

        await write(tester, 'osos');
        expectFits(tester, phone);
        expect(find.textContaining('OSOS'), findsNothing);
        expect(find.textContaining('osos'), findsNothing);
      });

      testWidgets('$name: the match over fits without scrolling', (
        tester,
      ) async {
        await startPhone(tester, phone);
        for (final leoGuesses in [true, false, true]) {
          await leoScores(tester, leoGuesses: leoGuesses);
          if (find.text('Siguiente ronda').evaluate().isNotEmpty) {
            await tester.ensureVisible(find.text('Siguiente ronda'));
            await tester.tap(find.text('Siguiente ronda'));
            await tester.pumpAndSettle();
          }
        }
        expect(find.text('¡Leo gana!'), findsOneWidget);

        expectFits(tester, phone);
      });
    }

    testWidgets('landscape: Rematch and Menu side by side', (tester) async {
      await startPhone(tester, iPhoneLandscape);
      for (final leoGuesses in [true, false, true]) {
        await leoScores(tester, leoGuesses: leoGuesses);
        if (find.text('Siguiente ronda').evaluate().isNotEmpty) {
          await tester.ensureVisible(find.text('Siguiente ronda'));
          await tester.tap(find.text('Siguiente ronda'));
          await tester.pumpAndSettle();
        }
      }

      final rematch = tester.getRect(find.text('Revancha'));
      final menu = tester.getRect(find.text('Menú'));
      expect(menu.center.dy, closeTo(rematch.center.dy, 1));
    });

    testWidgets('portrait: a 12-letter word with the scoreboard fits', (
      tester,
    ) async {
      await startPhone(tester, iPhonePortrait);
      await write(tester, 'rompecabezas');
      await ready(tester);

      expectFits(tester, iPhonePortrait);
      for (final finder in [
        find.text('Salir'),
        find.byType(ScoreCard).first,
        key('A'),
        key('Z'),
      ]) {
        expect(finder.hitTestable(), findsWidgets);
      }
    });
  });

  group('guessing in the supported range', () {
    Future<void> guessOn(
      WidgetTester tester,
      Device device, {
      ThemeData? theme,
    }) async {
      setPhone(tester, device.$2, device.$3);
      await tester.pumpWidget(screen(target: 3, theme: theme));
      await tester.pumpAndSettle();
      await write(tester, 'rompecabezas');
      await ready(tester);
    }

    void expectFits(WidgetTester tester, Device device) {
      expect(tester.takeException(), isNull);
      expectNoScroll(tester);
      expectControlsInside(tester, device.$2, device.$3);
    }

    for (final (layoutName, layoutTheme) in layoutThemes) {
      for (final device in supportedDevices) {
        testWidgets(
          '$layoutName ${device.$1}: a 12-letter word and the round over fit',
          (tester) async {
            await guessOn(tester, device, theme: layoutTheme);
            expectFits(tester, device);

            await guess(tester, 'ROMPECABZS');
            expect(find.text('Siguiente ronda'), findsOneWidget);
            expectFits(tester, device);
          },
        );
      }
    }

    testWidgets('360×540: the scoreboard in one row, the drawing ≥ 112 px', (
      tester,
    ) async {
      await guessOn(tester, supportedPortrait.first);

      expect(tester.widget<Scoreboard>(find.byType(Scoreboard)).oneRow, isTrue);
      expect(
        tester.getSize(find.byType(HangmanDrawing)).height,
        greaterThanOrEqualTo(112),
      );
    });

    testWidgets('iPhone 16: the scoreboard cards, as before', (tester) async {
      final iPhone = supportedPortrait.firstWhere(
        (d) => d.$1 == 'iPhone 16 393×852',
      );
      await guessOn(tester, iPhone);

      expect(
        tester.widget<Scoreboard>(find.byType(Scoreboard)).oneRow,
        isFalse,
      );
      expect(find.text('adivina'), findsOneWidget);
    });

    for (final device in [supportedPortrait.first, supportedLandscape.first]) {
      for (final (themeName, theme) in [...allThemes]) {
        testWidgets('${device.$1} $themeName: meets the a11y guidelines', (
          tester,
        ) async {
          await guessOn(tester, device, theme: withoutScenery(theme));

          await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
          await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
          await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
          await expectLater(tester, meetsGuideline(textContrastGuideline));
        });
      }
    }

    for (final device in supportedLandscape) {
      testWidgets('${device.$1}, long names, text at 200 %: no overflow', (
        tester,
      ) async {
        setPhone(tester, device.$2, device.$3);
        await tester.pumpWidget(
          screen(
            first: 'Maximilianos',
            second: 'Wwwwwwwwwwww',
            target: 3,
            textScaler: const TextScaler.linear(2),
          ),
        );
        await tester.pumpAndSettle();
        await write(tester, 'rompecabezas');
        await ready(tester);
        expect(tester.takeException(), isNull, reason: 'guessing');

        await guess(tester, 'ROMPECABZS');
        expect(tester.takeException(), isNull, reason: 'round over');
      });
    }

    for (final (layoutName, layoutTheme) in layoutThemes) {
      for (final device in belowRange) {
        testWidgets('$layoutName ${device.$1}, below the range: no overflow', (
          tester,
        ) async {
          await guessOn(tester, device, theme: layoutTheme);

          expect(tester.takeException(), isNull);
        });
      }
    }
  });

  group('the other phases in the supported range', () {
    Future<void> open(
      WidgetTester tester,
      Device device, {
      ThemeData? theme,
    }) async {
      setPhone(tester, device.$2, device.$3);
      await tester.pumpWidget(screen(target: 3, theme: theme));
      await tester.pumpAndSettle();
    }

    void expectFits(WidgetTester tester, Device device, String phase) {
      expect(tester.takeException(), isNull, reason: phase);
      expectNoScroll(tester);
      expectControlsInside(tester, device.$2, device.$3);
    }

    Future<void> playMatch(WidgetTester tester) async {
      for (final leoGuesses in [true, false, true]) {
        await leoScores(tester, leoGuesses: leoGuesses);
        if (find.text('Siguiente ronda').evaluate().isNotEmpty) {
          await tester.ensureVisible(find.text('Siguiente ronda'));
          await tester.tap(find.text('Siguiente ronda'));
          await tester.pumpAndSettle();
        }
      }
      expect(find.text('¡Leo gana!'), findsOneWidget);
    }

    Future<void> openExit(WidgetTester tester) async {
      await tester.tap(find.text('Salir'));
      await tester.pumpAndSettle();
    }

    Finder dialogButton(String text) => find.descendant(
      of: find.byType(ExitMatchDialog),
      matching: find.text(text),
    );

    for (final (layoutName, layoutTheme) in layoutThemes) {
      for (final device in supportedDevices) {
        testWidgets('$layoutName ${device.$1}: writing and hand-off fit', (
          tester,
        ) async {
          await open(tester, device, theme: layoutTheme);
          expectFits(tester, device, 'writing');

          await write(tester, 'osos');
          expect(find.text('Estoy listo/a'), findsOneWidget);
          expectFits(tester, device, 'hand-off');
        });

        testWidgets('$layoutName ${device.$1}: the match over fits', (
          tester,
        ) async {
          await open(tester, device, theme: layoutTheme);
          await playMatch(tester);

          expectFits(tester, device, 'match over');
        });

        testWidgets('$layoutName ${device.$1}: the exit dialog fits', (
          tester,
        ) async {
          await open(tester, device, theme: layoutTheme);
          await openExit(tester);

          expect(tester.takeException(), isNull);
          expectNoScroll(tester);
          final window = Offset.zero & device.$2;
          for (final text in ['Seguir jugando', 'Salir']) {
            final rect = tester.getRect(dialogButton(text));
            expect(
              window.contains(rect.topLeft) &&
                  window.contains(rect.bottomRight),
              isTrue,
              reason: text,
            );
          }
        });
      }
    }

    testWidgets('640×320: the hand-off drops its icon', (tester) async {
      await open(tester, supportedLandscape.first);
      await write(tester, 'osos');

      expect(find.byIcon(Icons.swap_horiz_rounded), findsNothing);
    });

    testWidgets('iPhone 16: the hand-off keeps its icon', (tester) async {
      setPhone(tester, iPhonePortrait.$1, iPhonePortrait.$2);
      await tester.pumpWidget(screen(target: 3));
      await tester.pumpAndSettle();
      await write(tester, 'osos');

      expect(find.byIcon(Icons.swap_horiz_rounded), findsOneWidget);
    });

    testWidgets('640×320: the dialog buttons side by side', (tester) async {
      await open(tester, supportedLandscape.first);
      await openExit(tester);

      final keep = tester.getRect(dialogButton('Seguir jugando'));
      final exit = tester.getRect(dialogButton('Salir'));
      expect(exit.center.dy, closeTo(keep.center.dy, 1));
      expect(hasFocus(tester, 'Seguir jugando'), isTrue);
    });

    testWidgets('640×320 at 200 %: the dialog does not overflow', (
      tester,
    ) async {
      setPhone(tester, supportedLandscape.first.$2, EdgeInsets.zero);
      await tester.pumpWidget(
        screen(target: 3, textScaler: const TextScaler.linear(2)),
      );
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Salir'));
      await openExit(tester);

      expect(tester.takeException(), isNull);
      expect(dialogButton('Seguir jugando'), findsOneWidget);
    });

    testWidgets('iPhone 16: the dialog buttons stacked', (tester) async {
      setPhone(tester, iPhonePortrait.$1, iPhonePortrait.$2);
      await tester.pumpWidget(screen(target: 3));
      await tester.pumpAndSettle();
      await openExit(tester);

      final keep = tester.getRect(dialogButton('Seguir jugando'));
      final exit = tester.getRect(dialogButton('Salir'));
      expect(exit.top, greaterThan(keep.bottom));
    });

    for (final device in [supportedPortrait.first, supportedLandscape.first]) {
      for (final (themeName, theme) in [...allThemes]) {
        testWidgets('${device.$1} $themeName: hand-off and dialog meet the '
            'a11y guidelines', (tester) async {
          await open(tester, device, theme: withoutScenery(theme));
          await write(tester, 'osos');
          await expectAccessibleScreen(tester);

          await openExit(tester);
          await expectAccessibleScreen(tester);
        });
      }
    }

    for (final (layoutName, layoutTheme) in layoutThemes) {
      for (final device in belowRange) {
        testWidgets('$layoutName ${device.$1}, below the range: no overflow', (
          tester,
        ) async {
          await open(tester, device, theme: layoutTheme);
          await write(tester, 'osos');
          await openExit(tester);

          expect(tester.takeException(), isNull);
        });
      }
    }
  });
}

Future<void> expectAccessibleScreen(WidgetTester tester) async {
  await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
  await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
  await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
  await expectLater(tester, meetsGuideline(textContrastGuideline));
}
