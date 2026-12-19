import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/app_palette.dart';
import 'package:hangman/ui/core/view_models/locale_view_model.dart';
import 'package:hangman/ui/core/widgets/kawaii_button.dart';
import 'package:hangman/ui/core/widgets/kawaii_hangman.dart';
import 'package:hangman/ui/home/widgets/home_screen.dart';
import 'package:hangman/ui/home/widgets/mode_buttons.dart';
import 'package:hangman/ui/core/widgets/sound_toggle_button.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/test_app.dart';

const compact = Size(390, 844);
const expanded = Size(1280, 800);

void main() {
  late List<String> taps;

  Widget home({TextScaler textScaler = TextScaler.noScaling}) {
    taps = [];
    return testApp(
      textScaler: textScaler,
      HomeScreen(
        localeViewModel: LocaleViewModel(),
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
    expect(find.byType(KawaiiHangman), findsOneWidget);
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
      final language = tester.getRect(find.byType(SegmentedButton<Locale>));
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

    final one = tester.getRect(find.byKey(ModeButtons.onePlayerKey));
    final two = tester.getRect(find.byKey(ModeButtons.twoPlayersKey));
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

    final illustration = tester.getRect(find.byType(KawaiiHangman));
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

  testWidgets('keyboard focus goes language, sound, 1 player, 2 players', (
    tester,
  ) async {
    setWindowSize(tester, compact);
    await tester.pumpWidget(home());

    Key? focusedButton() => FocusManager.instance.primaryFocus?.context
        ?.findAncestorWidgetOfExactType<KawaiiButton>()
        ?.key;
    bool focusInLanguage() =>
        FocusManager.instance.primaryFocus?.context
            ?.findAncestorWidgetOfExactType<SegmentedButton<Locale>>() !=
        null;

    final order = <String>[];
    bool focusInSound() =>
        FocusManager.instance.primaryFocus?.context
            ?.findAncestorWidgetOfExactType<SoundToggleButton>() !=
        null;

    for (var i = 0; i < 5; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      if (focusInLanguage()) {
        order.add('language');
      } else if (focusInSound()) {
        order.add('sound');
      } else if (focusedButton() == ModeButtons.onePlayerKey) {
        order.add('one');
      } else if (focusedButton() == ModeButtons.twoPlayersKey) {
        order.add('two');
      }
    }

    expect(order, ['language', 'language', 'sound', 'one', 'two']);
  });

  testWidgets('both mode buttons share the pink accent', (tester) async {
    setWindowSize(tester, compact);
    await tester.pumpWidget(home());

    for (final key in [ModeButtons.onePlayerKey, ModeButtons.twoPlayersKey]) {
      final button = tester.widget<KawaiiButton>(find.byKey(key));
      expect(button.color, AppPalette.light.pink);
    }
  });

  testWidgets('the tagline is calm, without exclamation marks', (tester) async {
    setWindowSize(tester, compact);
    await tester.pumpWidget(home());

    expect(find.text('Adivina la palabra letra a letra'), findsOneWidget);
  });

  for (final (name, size, titleSize) in [
    ('compact', compact, 40.0),
    ('expanded', expanded, 56.0),
  ]) {
    testWidgets('$name: the title is $titleSize px', (tester) async {
      setWindowSize(tester, size);
      await tester.pumpWidget(home());

      final title = tester.widget<Text>(find.text('Ahorcado'));
      expect(title.style!.fontSize, titleSize);
    });
  }
}
