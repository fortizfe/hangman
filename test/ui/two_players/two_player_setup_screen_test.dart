import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/domain/models/player_slot.dart';
import 'package:hangman/domain/models/two_player_match.dart';
import 'package:hangman/ui/two_players/widgets/two_player_setup_screen.dart';
import 'package:hangman/ui/core/widgets/sound_toggle_button.dart';
import 'package:hangman/ui/core/theme/app_theme.dart';
import 'package:hangman/ui/core/widgets/block_choice.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/safe_area_matchers.dart';
import '../../helpers/devices.dart';
import '../../helpers/test_app.dart';
import '../../helpers/themes.dart';

void main() {
  late List<TwoPlayerMatch> started;
  late int backs;

  Widget setup({
    Locale locale = const Locale('es'),
    TextScaler textScaler = TextScaler.noScaling,
    ThemeData? theme,
  }) {
    started = [];
    backs = 0;
    return testApp(
      locale: locale,
      textScaler: textScaler,
      theme: theme,
      TwoPlayerSetupScreen(onStart: started.add, onBack: () => backs++),
    );
  }

  Finder field(int number) =>
      find.widgetWithText(TextField, 'Nombre del jugador $number');

  testWidgets('two name fields, 5 points preselected and Start', (
    tester,
  ) async {
    await tester.pumpWidget(setup());

    expect(find.text('Preparad la partida'), findsOneWidget);
    expect(field(1), findsOneWidget);
    expect(field(2), findsOneWidget);
    final target = tester.widget<BlockChoice<int>>(
      find.byType(BlockChoice<int>),
    );
    expect(target.selected, 5);
    expect(find.text('3 puntos'), findsOneWidget);
    expect(find.text('7 puntos'), findsOneWidget);
    expect(find.text('Empezar'), findsOneWidget);
  });

  testWidgets('the chosen target wears a check mark, not just a colour', (
    tester,
  ) async {
    await tester.pumpWidget(setup());

    Finder checkIn(String label) => find.descendant(
      of: find.ancestor(
        of: find.text(label),
        matching: find.byType(FilledButton),
      ),
      matching: find.byIcon(Icons.check_rounded),
    );
    expect(checkIn('5 puntos'), findsOneWidget);
    expect(checkIn('3 puntos'), findsNothing);

    await tester.tap(find.text('7 puntos'));
    await tester.pumpAndSettle();

    expect(checkIn('7 puntos'), findsOneWidget);
    expect(checkIn('5 puntos'), findsNothing);
  });

  testWidgets('starts with the names and the chosen target', (tester) async {
    await tester.pumpWidget(setup());

    await tester.enterText(field(1), '  Ana ');
    await tester.enterText(field(2), 'Leo');
    await tester.tap(find.text('7 puntos'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Empezar'));

    final match = started.single;
    expect(match.name(PlayerSlot.first), 'Ana');
    expect(match.name(PlayerSlot.second), 'Leo');
    expect(match.target, 7);
  });

  testWidgets('blank names start too (the game shows Player 1 and 2)', (
    tester,
  ) async {
    await tester.pumpWidget(setup());

    await tester.tap(find.text('Empezar'));

    expect(started.single.name(PlayerSlot.first), isEmpty);
    expect(started.single.target, TwoPlayerMatch.defaultTarget);
  });

  testWidgets('names stop at 12 characters and show the limit', (tester) async {
    await tester.pumpWidget(setup());

    await tester.enterText(field(1), 'Maximilianoooo');
    await tester.pump();

    expect(find.text('Maximilianoo'), findsOneWidget);
    expect(find.text('12/12'), findsOneWidget);
  });

  testWidgets('the browser does not remember or suggest names', (tester) async {
    await tester.pumpWidget(setup());

    for (final editable in tester.widgetList<EditableText>(
      find.byType(EditableText),
    )) {
      expect(editable.autofillHints, isNull);
    }
  });

  testWidgets('the sound button is in the top bar', (tester) async {
    await tester.pumpWidget(setup());

    expect(find.byType(SoundToggleButton), findsOneWidget);
  });

  testWidgets('Back', (tester) async {
    await tester.pumpWidget(setup());

    await tester.tap(find.text('Volver'));

    expect(backs, 1);
  });

  testWidgets('English texts', (tester) async {
    await tester.pumpWidget(setup(locale: const Locale('en')));

    expect(find.text('Set up the game'), findsOneWidget);
    expect(find.text("Player 1's name"), findsOneWidget);
    expect(find.text('5 points'), findsOneWidget);
  });

  testWidgets('the first name field has the focus', (tester) async {
    await tester.pumpWidget(setup());
    await tester.pumpAndSettle();

    expect(
      tester
          .widget<EditableText>(find.byType(EditableText).first)
          .focusNode
          .hasFocus,
      isTrue,
    );
  });

  for (final (name, size) in [
    ('compact', const Size(390, 844)),
    ('expanded', const Size(1280, 800)),
  ]) {
    testWidgets('$name: meets the a11y guidelines', (tester) async {
      setWindowSize(tester, size);
      await tester.pumpWidget(setup());

      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      await expectLater(tester, meetsGuideline(textContrastGuideline));
    });

    testWidgets('$name: text at 200% does not overflow', (tester) async {
      setWindowSize(tester, size);
      await tester.pumpWidget(setup(textScaler: const TextScaler.linear(2)));

      expect(tester.takeException(), isNull);
    });
  }

  for (final (name, phone) in [
    ('portrait', iPhonePortrait),
    ('landscape', iPhoneLandscape),
  ]) {
    testWidgets('iPhone 16 $name: no control under the system UI', (
      tester,
    ) async {
      setPhone(tester, phone.$1, phone.$2);
      await tester.pumpWidget(setup());
      expectControlsInside(tester, phone.$1, phone.$2);
    });
  }

  group('on an iPhone 16', () {
    for (final (name, phone) in [
      ('portrait', iPhonePortrait),
      ('landscape', iPhoneLandscape),
    ]) {
      for (final (themeName, theme) in [...allThemes]) {
        testWidgets('$name $themeName: fits without scrolling', (tester) async {
          setPhone(tester, phone.$1, phone.$2);
          await tester.pumpWidget(setup(theme: withoutScenery(theme)));
          await tester.pumpAndSettle();

          expect(tester.takeException(), isNull);
          expectNoScroll(tester);
          expectControlsInside(tester, phone.$1, phone.$2);
          await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
          await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
          await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
          await expectLater(tester, meetsGuideline(textContrastGuideline));
        });
      }
    }

    testWidgets('portrait: Start sits in the thumb zone', (tester) async {
      setPhone(tester, iPhonePortrait.$1, iPhonePortrait.$2);
      await tester.pumpWidget(setup());

      expect(
        tester.getRect(find.text('Empezar')).center.dy,
        greaterThan(iPhonePortrait.$1.height / 2),
      );
    });

    testWidgets('landscape: names side by side, points beside Start', (
      tester,
    ) async {
      setPhone(tester, iPhoneLandscape.$1, iPhoneLandscape.$2);
      await tester.pumpWidget(setup());

      final first = tester.getRect(field(1));
      final second = tester.getRect(field(2));
      expect(second.top, first.top);
      expect(second.left, greaterThan(first.right));
      final points = tester.getRect(find.byType(BlockChoice<int>));
      final start = tester.getRect(find.text('Empezar'));
      expect(start.left, greaterThan(points.left));
      expect(start.top, lessThan(points.bottom));
    });

    testWidgets('with the system keyboard open the field stays visible', (
      tester,
    ) async {
      setPhone(tester, iPhonePortrait.$1, iPhonePortrait.$2);
      tester.view.viewInsets = FakeViewPadding(
        bottom: 336 * tester.view.devicePixelRatio,
      );
      addTearDown(tester.view.resetViewInsets);
      await tester.pumpWidget(setup());
      await tester.tap(field(2));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      final visible = iPhonePortrait.$1.height - 336;
      expect(tester.getRect(field(2)).bottom, lessThanOrEqualTo(visible));
    });

    for (final size in [const Size(852, 393), const Size(667, 375)]) {
      testWidgets('landscape ${size.width.toInt()}×${size.height.toInt()} '
          'at 200 %: Start keeps its word on one line', (tester) async {
        setPhone(tester, size, iPhoneLandscape.$2);
        await tester.pumpWidget(setup(textScaler: const TextScaler.linear(2)));

        expect(tester.takeException(), isNull);
        await tester.ensureVisible(find.text('Empezar'));
        final text = tester.getSize(find.text('Empezar'));
        final style = tester.widget<Text>(find.text('Empezar'));
        expect(style.data, 'Empezar');
        // One line: no taller than the line height of its font at 200 %.
        expect(text.height, lessThan(80));
        expect(text.width, greaterThan(text.height));
      });
    }

    testWidgets('text at 200 % scrolls without overflowing', (tester) async {
      setPhone(tester, iPhonePortrait.$1, iPhonePortrait.$2);
      await tester.pumpWidget(setup(textScaler: const TextScaler.linear(2)));

      expect(tester.takeException(), isNull);
      await tester.ensureVisible(find.text('Empezar'));
      expect(find.text('Empezar').hitTestable(), findsOneWidget);
    });
  });

  group('in the supported range', () {
    for (final (layoutName, layoutTheme) in layoutThemes) {
      for (final device in supportedDevices) {
        testWidgets('$layoutName ${device.$1}: fits without scrolling', (
          tester,
        ) async {
          setPhone(tester, device.$2, device.$3);
          await tester.pumpWidget(setup(theme: layoutTheme));
          await tester.pumpAndSettle();

          expect(tester.takeException(), isNull);
          expectNoScroll(tester);
          expectControlsInside(tester, device.$2, device.$3);
        });
      }
    }

    testWidgets('360×540: the title on one line, the points in one row', (
      tester,
    ) async {
      setWindowSize(tester, const Size(360, 540));
      await tester.pumpWidget(setup());

      final title = tester.getSize(find.text('Preparad la partida'));
      expect(title.height, lessThan(48));
      final three = tester.getRect(find.text('3 puntos'));
      final seven = tester.getRect(find.text('7 puntos'));
      expect(seven.center.dy, closeTo(three.center.dy, 1));
    });

    testWidgets('iPhone 16: the big title, as before', (tester) async {
      setPhone(tester, iPhonePortrait.$1, iPhonePortrait.$2);
      await tester.pumpWidget(setup());

      final title = tester.widget<Text>(find.text('Preparad la partida'));
      expect(
        title.style!.fontSize,
        AppTheme.light().textTheme.displaySmall!.fontSize,
      );
    });

    for (final (themeName, theme) in [...allThemes]) {
      testWidgets('360×540 $themeName: meets the a11y guidelines', (
        tester,
      ) async {
        setWindowSize(tester, const Size(360, 540));
        await tester.pumpWidget(setup(theme: theme));

        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        await expectLater(tester, meetsGuideline(textContrastGuideline));
      });
    }

    for (final (layoutName, layoutTheme) in layoutThemes) {
      for (final device in belowRange) {
        testWidgets('$layoutName ${device.$1}, below the range: no overflow', (
          tester,
        ) async {
          setPhone(tester, device.$2, device.$3);
          await tester.pumpWidget(setup(theme: layoutTheme));

          expect(tester.takeException(), isNull);
        });
      }
    }
  });
}
