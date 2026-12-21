import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/app_palette.dart';
import 'package:hangman/ui/core/view_models/locale_view_model.dart';
import 'package:hangman/ui/core/view_models/theme_view_model.dart';
import 'package:hangman/ui/core/widgets/theme_button.dart';
import 'package:hangman/ui/core/widgets/theme_panel.dart';
import 'package:hangman/ui/core/widgets/block_button.dart';
import 'package:hangman/ui/core/widgets/hangman_drawing.dart';
import 'package:hangman/ui/home/widgets/home_screen.dart';
import 'package:hangman/ui/home/widgets/mode_buttons.dart';
import 'package:hangman/ui/core/widgets/sound_toggle_button.dart';
import 'package:hangman/ui/core/widgets/block_choice.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/safe_area_matchers.dart';
import '../../helpers/devices.dart';
import '../../helpers/test_app.dart';
import '../../helpers/themes.dart';

const compact = Size(390, 844);
const expanded = Size(1280, 800);

void main() {
  late List<String> taps;

  Widget home({
    TextScaler textScaler = TextScaler.noScaling,
    ThemeData? theme,
  }) {
    taps = [];
    return testApp(
      textScaler: textScaler,
      theme: theme,
      HomeScreen(
        localeViewModel: LocaleViewModel(),
        themeViewModel: ThemeViewModel(),
        onOnePlayer: () => taps.add('one'),
        onTwoPlayers: () => taps.add('two'),
      ),
    );
  }

  Future<void> expectAccessible(WidgetTester tester) async {
    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    await expectLater(tester, meetsGuideline(textContrastGuideline));
  }

  testWidgets('shows title, illustration and both mode buttons', (
    tester,
  ) async {
    setWindowSize(tester, compact);
    await tester.pumpWidget(home());

    expect(find.text('Ahorcado'), findsOneWidget);
    expect(find.byType(HangmanDrawing), findsOneWidget);
    expect(find.text('1 jugador'), findsOneWidget);
    expect(find.text('2 jugadores'), findsOneWidget);
  });

  for (final (name, size) in [('compact', compact), ('expanded', expanded)]) {
    testWidgets('$name: the sound button sits beside the language', (
      tester,
    ) async {
      setWindowSize(tester, size);
      await tester.pumpWidget(home());

      final sound = tester.getRect(find.byType(SoundToggleButton));
      final language = tester.getRect(find.byType(BlockChoice<Locale>));
      expect(sound.left, greaterThanOrEqualTo(language.right));
      expect(sound.center.dy, closeTo(language.center.dy, 4));
    });
  }

  testWidgets('mode buttons report which mode was chosen', (tester) async {
    setWindowSize(tester, compact);
    await tester.pumpWidget(home());

    await tester.tap(find.text('1 jugador'));
    await tester.tap(find.text('2 jugadores'));

    expect(taps, ['one', 'two']);
  });

  testWidgets('compact: buttons stacked, full width, big targets', (
    tester,
  ) async {
    setWindowSize(tester, compact);
    await tester.pumpWidget(home());

    // The visible face of each block, not the block with its shadow.
    Rect face(Key key) => tester.getRect(
      find.descendant(of: find.byKey(key), matching: find.byType(FilledButton)),
    );
    final one = face(ModeButtons.onePlayerKey);
    final two = face(ModeButtons.twoPlayersKey);
    expect(two.top, greaterThan(one.bottom));
    expect(one.left, two.left);
    expect(one.width, greaterThan(compact.width * 0.8));
    expect(one.height, greaterThanOrEqualTo(48));
    await expectAccessible(tester);
  });

  testWidgets('expanded: illustration beside the title, centred content', (
    tester,
  ) async {
    setWindowSize(tester, expanded);
    await tester.pumpWidget(home());

    final illustration = tester.getRect(find.byType(HangmanDrawing));
    final title = tester.getRect(find.text('Ahorcado'));
    expect(illustration.right, lessThanOrEqualTo(title.left));
    final one = tester.getRect(find.byKey(ModeButtons.onePlayerKey));
    expect(one.width, lessThan(expanded.width / 2));
    await expectAccessible(tester);
  });

  for (final (name, size) in [('compact', compact), ('expanded', expanded)]) {
    testWidgets('$name: text at 200% does not overflow', (tester) async {
      setWindowSize(tester, size);
      await tester.pumpWidget(home(textScaler: const TextScaler.linear(2)));

      expect(tester.takeException(), isNull);
      expect(find.text('1 jugador'), findsOneWidget);
    });
  }

  testWidgets('title is announced as a header', (tester) async {
    setWindowSize(tester, compact);
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(home());

    expect(
      tester.getSemantics(find.text('Ahorcado')),
      matchesSemantics(label: 'Ahorcado', isHeader: true),
    );
    handle.dispose();
  });

  testWidgets(
    'keyboard focus goes theme, language, sound, 1 player, 2 players',
    (tester) async {
      setWindowSize(tester, compact);
      await tester.pumpWidget(home());

      Key? focusedButton() => FocusManager.instance.primaryFocus?.context
          ?.findAncestorWidgetOfExactType<BlockButton>()
          ?.key;
      bool focusInLanguage() =>
          FocusManager.instance.primaryFocus?.context
              ?.findAncestorWidgetOfExactType<BlockChoice<Locale>>() !=
          null;

      final order = <String>[];
      bool focusInTheme() =>
          FocusManager.instance.primaryFocus?.context
              ?.findAncestorWidgetOfExactType<ThemeButton>() !=
          null;
      bool focusInSound() =>
          FocusManager.instance.primaryFocus?.context
              ?.findAncestorWidgetOfExactType<SoundToggleButton>() !=
          null;

      for (var i = 0; i < 6; i++) {
        await tester.sendKeyEvent(LogicalKeyboardKey.tab);
        await tester.pump();
        if (focusInTheme()) {
          order.add('theme');
        } else if (focusInLanguage()) {
          order.add('language');
        } else if (focusInSound()) {
          order.add('sound');
        } else if (focusedButton() == ModeButtons.onePlayerKey) {
          order.add('one');
        } else if (focusedButton() == ModeButtons.twoPlayersKey) {
          order.add('two');
        }
      }

      expect(order, ['theme', 'language', 'language', 'sound', 'one', 'two']);
    },
  );

  testWidgets('both mode buttons share the accent', (tester) async {
    setWindowSize(tester, compact);
    await tester.pumpWidget(home());

    for (final key in [ModeButtons.onePlayerKey, ModeButtons.twoPlayersKey]) {
      final button = tester.widget<BlockButton>(find.byKey(key));
      expect(button.color, AppPalette.light.accent);
    }
  });

  testWidgets('the tagline is calm, without exclamation marks', (tester) async {
    setWindowSize(tester, compact);
    await tester.pumpWidget(home());

    expect(find.text('Adivina la palabra letra a letra'), findsOneWidget);
  });

  for (final (name, size, titleSize) in [
    ('compact', compact, 56.0),
    ('expanded', expanded, 56.0),
    ('phone landscape', iPhoneLandscape.$1, 44.0),
  ]) {
    testWidgets('$name: the title is $titleSize px', (tester) async {
      setWindowSize(tester, size);
      await tester.pumpWidget(home());

      final title = tester.widget<Text>(find.text('Ahorcado'));
      expect(title.style!.fontSize, titleSize);
    });
  }

  for (final (name, phone) in [
    ('portrait', iPhonePortrait),
    ('landscape', iPhoneLandscape),
  ]) {
    final (size, padding) = phone;

    testWidgets('iPhone 16 $name: everything fits without scrolling', (
      tester,
    ) async {
      setPhone(tester, size, padding);
      await tester.pumpWidget(home());

      expect(tester.takeException(), isNull);
      expectNoScroll(tester);
      for (final text in ['Ahorcado', '1 jugador', '2 jugadores']) {
        expect(find.text(text).hitTestable(), findsOneWidget);
      }
      expect(find.byType(HangmanDrawing), findsOneWidget);
    });

    testWidgets('iPhone 16 $name: no control under the island or indicator', (
      tester,
    ) async {
      setPhone(tester, size, padding);
      await tester.pumpWidget(home());

      expectControlsInside(tester, size, padding);
    });

    testWidgets('iPhone 16 $name: the drawing gets a generous share', (
      tester,
    ) async {
      setPhone(tester, size, padding);
      await tester.pumpWidget(home());

      final drawing = tester.getSize(find.byType(HangmanDrawing));
      expect(drawing.height, greaterThan(size.height * 0.3));
    });
  }

  testWidgets('iPhone 16 portrait: mode buttons sit low, in the thumb zone', (
    tester,
  ) async {
    final (size, padding) = iPhonePortrait;
    setPhone(tester, size, padding);
    await tester.pumpWidget(home());

    final two = tester.getRect(find.byKey(ModeButtons.twoPlayersKey));
    expect(two.bottom, greaterThan(size.height * 0.85));
    final drawing = tester.getRect(find.byType(HangmanDrawing));
    expect(
      drawing.bottom,
      lessThan(tester.getRect(find.byKey(ModeButtons.onePlayerKey)).top),
    );
  });

  testWidgets(
    'iPhone 16 landscape: drawing on the left, buttons on the right',
    (tester) async {
      final (size, padding) = iPhoneLandscape;
      setPhone(tester, size, padding);
      await tester.pumpWidget(home());

      final drawing = tester.getRect(find.byType(HangmanDrawing));
      final one = tester.getRect(find.byKey(ModeButtons.onePlayerKey));
      expect(drawing.right, lessThanOrEqualTo(one.left));
    },
  );

  for (final (name, theme) in [...allThemes]) {
    for (final (layout, phone) in [
      ('portrait', iPhonePortrait),
      ('landscape', iPhoneLandscape),
    ]) {
      testWidgets('$name $layout: meets the accessibility guidelines', (
        tester,
      ) async {
        setPhone(tester, phone.$1, phone.$2);
        await tester.pumpWidget(home(theme: theme));

        await expectAccessible(tester);
      });
    }
  }

  testWidgets('text at 200% on an iPhone scrolls instead of overflowing', (
    tester,
  ) async {
    final (size, padding) = iPhonePortrait;
    setPhone(tester, size, padding);
    await tester.pumpWidget(home(textScaler: const TextScaler.linear(2)));

    expect(tester.takeException(), isNull);
    await tester.scrollUntilVisible(find.text('2 jugadores'), 100);
    expect(find.text('2 jugadores').hitTestable(), findsOneWidget);
  });

  testWidgets('a short compact window scrolls instead of overflowing', (
    tester,
  ) async {
    setWindowSize(tester, const Size(390, 330));
    await tester.pumpWidget(home());

    expect(tester.takeException(), isNull);
    await tester.scrollUntilVisible(find.text('2 jugadores'), 100);
    expect(find.text('2 jugadores').hitTestable(), findsOneWidget);
  });

  for (final (locale, description) in [
    (
      const Locale('es'),
      'Un monstruito lila con cuernos y sonriente, junto a una horca de '
          'bloques de colores',
    ),
    (
      const Locale('en'),
      'A smiling purple monster with horns, next to a gallows made of '
          'colourful blocks',
    ),
  ]) {
    testWidgets(
      'a screen reader describes the monster (${locale.languageCode})',
      (tester) async {
        final handle = tester.ensureSemantics();
        setWindowSize(tester, compact);
        await tester.pumpWidget(
          testApp(
            locale: locale,
            HomeScreen(
              localeViewModel: LocaleViewModel(),
              themeViewModel: ThemeViewModel(),
              onOnePlayer: () {},
              onTwoPlayers: () {},
            ),
          ),
        );

        expect(find.bySemanticsLabel(description), findsOneWidget);
        handle.dispose();
      },
    );
  }

  for (final (name, size) in [('compact', compact), ('expanded', expanded)]) {
    testWidgets('$name: the theme button opens the panel', (tester) async {
      setWindowSize(tester, size);
      await tester.pumpWidget(home());

      expect(find.byType(ThemeButton), findsOneWidget);
      await tester.tap(find.byType(ThemeButton));
      await tester.pumpAndSettle();

      expect(find.byType(ThemePanel), findsOneWidget);
    });
  }

  group('with the theme panel open', () {
    Future<void> openPanel(WidgetTester tester) async {
      await tester.tap(find.byType(ThemeButton));
      await tester.pumpAndSettle();
    }

    for (final (themeName, theme) in [...allThemes]) {
      for (final device in supportedDevices) {
        testWidgets('$themeName ${device.$1}: fits without scrolling', (
          tester,
        ) async {
          setPhone(tester, device.$2, device.$3);
          await tester.pumpWidget(home(theme: theme));
          await openPanel(tester);

          expect(tester.takeException(), isNull);
          expect(find.byType(ThemePanel), findsOneWidget);
          expectNoScroll(tester);
          expectControlsInside(tester, device.$2, device.$3);
        });
      }

      for (final device in belowRange) {
        testWidgets('$themeName ${device.$1}, below the range: no overflow', (
          tester,
        ) async {
          setPhone(tester, device.$2, device.$3);
          await tester.pumpWidget(home(theme: theme));
          await openPanel(tester);

          expect(tester.takeException(), isNull);
        });
      }
    }
  });

  group('in the supported range', () {
    for (final (layoutName, layoutTheme) in layoutThemes) {
      for (final device in supportedDevices) {
        testWidgets('$layoutName ${device.$1}: fits without scrolling', (
          tester,
        ) async {
          setPhone(tester, device.$2, device.$3);
          await tester.pumpWidget(home(theme: layoutTheme));
          await tester.pumpAndSettle();

          expect(tester.takeException(), isNull);
          expectNoScroll(tester);
          expectControlsInside(tester, device.$2, device.$3);
        });
      }
    }

    testWidgets('640×320: the title still above the buttons, a bit closer', (
      tester,
    ) async {
      setWindowSize(tester, const Size(640, 320));
      await tester.pumpWidget(home());

      final title = tester.getRect(find.text('Ahorcado'));
      final one = tester.getRect(find.text('1 jugador'));
      expect(one.top, greaterThan(title.bottom));
    });

    for (final (layoutName, layoutTheme) in layoutThemes) {
      for (final device in belowRange) {
        testWidgets('$layoutName ${device.$1}, below the range: no overflow', (
          tester,
        ) async {
          setPhone(tester, device.$2, device.$3);
          await tester.pumpWidget(home(theme: layoutTheme));

          expect(tester.takeException(), isNull);
        });
      }
    }
  });
}
