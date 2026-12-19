import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/domain/models/difficulty.dart';
import 'package:hangman/ui/one_player/widgets/difficulty_screen.dart';
import 'package:hangman/ui/core/widgets/sound_toggle_button.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/safe_area_matchers.dart';
import '../../helpers/test_app.dart';

void main() {
  late List<Object> events;

  Widget screen({TextScaler textScaler = TextScaler.noScaling}) {
    events = [];
    return testApp(
      textScaler: textScaler,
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
    expect(find.text('3-5 letras · 12 fallos'), findsOneWidget);
    expect(find.text('Medio'), findsOneWidget);
    expect(find.text('6-8 letras · 10 fallos'), findsOneWidget);
    expect(find.text('Difícil'), findsOneWidget);
    expect(find.text('9-12 letras · 8 fallos'), findsOneWidget);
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
    expect(find.text('9-12 letters · 8 misses'), findsOneWidget);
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
}
