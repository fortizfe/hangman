import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/domain/models/difficulty.dart';
import 'package:hangman/ui/core/widgets/block_button.dart';
import 'package:hangman/ui/one_player/widgets/difficulty_screen.dart';
import 'package:hangman/ui/core/widgets/sound_toggle_button.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/safe_area_matchers.dart';
import '../../helpers/devices.dart';
import '../../helpers/test_app.dart';
import '../../helpers/themes.dart';

void main() {
  late List<Object> events;

  Widget screen({
    TextScaler textScaler = TextScaler.noScaling,
    ThemeData? theme,
  }) {
    events = [];
    return testApp(
      textScaler: textScaler,
      theme: theme,
      DifficultyScreen(
        onSelected: events.add,
        onBack: () => events.add('back'),
      ),
    );
  }

  testWidgets('offers the three difficulties with their rules', (tester) async {
    await tester.pumpWidget(screen());

    expect(find.text('Elige la dificultad'), findsOneWidget);
    expect(find.text('Fácil'), findsOneWidget);
    expect(find.text('12 fallos · con pista'), findsOneWidget);
    expect(find.text('Medio'), findsOneWidget);
    expect(find.text('9 fallos · pista por 1 fallo'), findsOneWidget);
    expect(find.text('Difícil'), findsOneWidget);
    expect(find.text('6 fallos · sin pista'), findsOneWidget);
  });

  testWidgets('the sound button is in the top bar', (tester) async {
    await tester.pumpWidget(screen());

    expect(find.byType(SoundToggleButton), findsOneWidget);
  });

  testWidgets('reports the chosen difficulty and Back', (tester) async {
    await tester.pumpWidget(screen());

    await tester.tap(find.text('Medio'));
    await tester.tap(find.text('Volver'));

    expect(events, [Difficulty.medium, 'back']);
  });

  testWidgets('English texts', (tester) async {
    await tester.pumpWidget(
      testApp(
        locale: const Locale('en'),
        DifficultyScreen(onSelected: (_) {}, onBack: () {}),
      ),
    );

    expect(find.text('Choose the difficulty'), findsOneWidget);
    expect(find.text('12 misses · with hint'), findsOneWidget);
    expect(find.text('9 misses · hint costs 1 miss'), findsOneWidget);
    expect(find.text('6 misses · no hint'), findsOneWidget);
  });

  for (final (name, size) in [
    ('compact', const Size(390, 844)),
    ('expanded', const Size(1280, 800)),
  ]) {
    testWidgets('$name: meets the a11y guidelines', (tester) async {
      setWindowSize(tester, size);
      await tester.pumpWidget(screen());

      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      await expectLater(tester, meetsGuideline(textContrastGuideline));
    });

    testWidgets('$name: text at 200% does not overflow', (tester) async {
      setWindowSize(tester, size);
      await tester.pumpWidget(screen(textScaler: const TextScaler.linear(2)));

      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('title is announced as a header', (tester) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(screen());

    expect(
      tester.getSemantics(find.text('Elige la dificultad')),
      matchesSemantics(label: 'Elige la dificultad', isHeader: true),
    );
    handle.dispose();
  });

  for (final (name, phone) in [
    ('portrait', iPhonePortrait),
    ('landscape', iPhoneLandscape),
  ]) {
    testWidgets('iPhone 16 $name: no control under the system UI', (
      tester,
    ) async {
      setPhone(tester, phone.$1, phone.$2);
      await tester.pumpWidget(screen());
      expectControlsInside(tester, phone.$1, phone.$2);
    });
  }

  for (final (name, phone) in [
    ('portrait', iPhonePortrait),
    ('landscape', iPhoneLandscape),
  ]) {
    testWidgets('iPhone 16 $name: fits without scrolling', (tester) async {
      setPhone(tester, phone.$1, phone.$2);
      await tester.pumpWidget(screen());

      expect(tester.takeException(), isNull);
      expectNoScroll(tester);
      for (final text in ['Elige la dificultad', 'Fácil', 'Medio', 'Difícil']) {
        expect(find.text(text).hitTestable(), findsOneWidget);
      }
    });

    for (final (themeName, theme) in [...allThemes]) {
      testWidgets('iPhone 16 $name $themeName: meets the a11y guidelines', (
        tester,
      ) async {
        setPhone(tester, phone.$1, phone.$2);
        await tester.pumpWidget(screen(theme: withoutScenery(theme)));

        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        await expectLater(tester, meetsGuideline(textContrastGuideline));
      });
    }
  }

  testWidgets('iPhone 16 landscape: the three blocks side by side', (
    tester,
  ) async {
    setPhone(tester, iPhoneLandscape.$1, iPhoneLandscape.$2);
    await tester.pumpWidget(screen());

    final blocks = find.byType(BlockButton);
    expect(blocks, findsNWidgets(3));
    final easy = tester.getRect(blocks.at(0));
    final hard = tester.getRect(blocks.at(2));
    expect(hard.top, easy.top);
    expect(hard.left, greaterThan(easy.right));
  });

  testWidgets('iPhone 16 portrait: the three blocks stacked, full width', (
    tester,
  ) async {
    setPhone(tester, iPhonePortrait.$1, iPhonePortrait.$2);
    await tester.pumpWidget(screen());

    final blocks = find.byType(BlockButton);
    final easy = tester.getRect(blocks.at(0));
    final hard = tester.getRect(blocks.at(2));
    expect(hard.top, greaterThan(easy.bottom));
    expect(easy.width, greaterThan(300));
  });

  testWidgets('iPhone 16 portrait: Back stays at the top, not centred', (
    tester,
  ) async {
    setPhone(tester, iPhonePortrait.$1, iPhonePortrait.$2);
    await tester.pumpWidget(screen());

    final back = tester.getRect(find.text('Volver'));
    expect(back.top, lessThan(iPhonePortrait.$2.top + 48));
  });

  group('in the supported range', () {
    for (final (layoutName, layoutTheme) in layoutThemes) {
      for (final device in supportedDevices) {
        testWidgets('$layoutName ${device.$1}: fits without scrolling', (
          tester,
        ) async {
          setPhone(tester, device.$2, device.$3);
          await tester.pumpWidget(screen(theme: layoutTheme));
          await tester.pumpAndSettle();

          expect(tester.takeException(), isNull);
          expectNoScroll(tester);
          expectControlsInside(tester, device.$2, device.$3);
        });
      }
    }

    for (final (layoutName, layoutTheme) in layoutThemes) {
      for (final device in belowRange) {
        testWidgets('$layoutName ${device.$1}, below the range: no overflow', (
          tester,
        ) async {
          setPhone(tester, device.$2, device.$3);
          await tester.pumpWidget(screen(theme: layoutTheme));

          expect(tester.takeException(), isNull);
        });
      }
    }
  });
}
