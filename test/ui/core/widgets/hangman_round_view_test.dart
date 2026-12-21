import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/data/repositories/sound_repository.dart';
import 'package:hangman/domain/models/hangman_game.dart';
import 'package:hangman/domain/models/sound_effect.dart';
import 'package:hangman/domain/models/word.dart';
import 'package:hangman/ui/core/view_models/sound_view_model.dart';
import 'package:hangman/ui/core/widgets/app_top_bar.dart';
import 'package:hangman/ui/core/widgets/letter_keyboard.dart';
import 'package:hangman/ui/core/widgets/hangman_mood.dart';
import 'package:hangman/ui/core/widgets/hangman_round_view.dart';
import 'package:hangman/ui/core/widgets/misses_left.dart';
import 'package:hangman/ui/core/widgets/word_slots.dart';
import 'package:hangman/ui/core/widgets/sound_toggle_button.dart';
import 'package:hangman/ui/core/widgets/hangman_drawing.dart';
import 'package:hangman/ui/core/widgets/letter_key.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/announcements.dart';
import '../../../helpers/fake_sound_effect_player.dart';
import '../../../helpers/test_app.dart';

const compact = Size(390, 844);
const expanded = Size(1280, 800);

/// Plays [word] on the round view the way a screen would.
class _Host extends StatefulWidget {
  const _Host({
    required this.word,
    this.languageCode = 'es',
    this.scoreboard,
    this.endSound,
  });

  final String word;
  final String languageCode;
  final Widget Function(bool oneRow)? scoreboard;
  final SoundEffect? Function(HangmanGame game)? endSound;

  @override
  State<_Host> createState() => _HostState();
}

class _HostState extends State<_Host> {
  late final game = HangmanGame(
    word: Word(text: widget.word, category: ''),
    maxMisses: 3,
  );
  final endFocus = FocusNode();

  @override
  void dispose() {
    endFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: HangmanRoundView(
        game: game,
        languageCode: widget.languageCode,
        onGuess: (letter) {
          final outcome = game.guess(letter);
          setState(() {});
          return outcome;
        },
        scoreboard: widget.scoreboard,
        endAnnouncement: (game) =>
            game.isWon ? 'won ${game.word.text}' : 'lost',
        endSound: widget.endSound,
        endFocusNode: endFocus,
        endPanel: FilledButton(
          focusNode: endFocus,
          onPressed: () {},
          child: const Text('next'),
        ),
      ),
    );
  }
}

void main() {
  late FakeSoundEffectPlayer player;
  late SoundViewModel sounds;

  setUp(() {
    player = FakeSoundEffectPlayer();
    sounds = SoundViewModel(SoundRepository(player));
  });

  Future<void> start(WidgetTester tester, Widget host, {Size size = compact}) {
    setWindowSize(tester, size);
    return tester
        .pumpWidget(testApp(host, sounds: sounds))
        .then((_) => tester.pumpAndSettle());
  }

  Finder key(String letter) =>
      find.byWidgetPredicate((w) => w is LetterKey && w.letter == letter);

  Future<void> press(
    WidgetTester tester,
    LogicalKeyboardKey key,
    String c,
  ) async {
    await tester.sendKeyEvent(key, character: c);
    await tester.pumpAndSettle();
  }

  group('sounds', () {
    testWidgets('a hit and a miss, with either keyboard; repeats are silent', (
      tester,
    ) async {
      await start(tester, const _Host(word: 'oso'));

      await tester.tap(key('O'));
      await tester.pumpAndSettle();
      await press(tester, LogicalKeyboardKey.keyZ, 'z');
      await tester.tap(key('O'));
      await tester.pumpAndSettle();

      expect(player.played, [SoundEffect.hit, SoundEffect.miss]);
    });

    testWidgets('the guessed word plays win instead of the last hit', (
      tester,
    ) async {
      await start(tester, const _Host(word: 'oso'));

      await press(tester, LogicalKeyboardKey.keyO, 'o');
      await press(tester, LogicalKeyboardKey.keyS, 's');

      expect(player.played, [SoundEffect.hit, SoundEffect.win]);
    });

    testWidgets('the lost word plays lose instead of the last miss', (
      tester,
    ) async {
      await start(tester, const _Host(word: 'oso'));

      for (final (key, c) in [
        (LogicalKeyboardKey.keyA, 'a'),
        (LogicalKeyboardKey.keyB, 'b'),
        (LogicalKeyboardKey.keyC, 'c'),
      ]) {
        await press(tester, key, c);
      }

      expect(player.played, [
        SoundEffect.miss,
        SoundEffect.miss,
        SoundEffect.lose,
      ]);
    });

    testWidgets('the screen can choose the ending sound', (tester) async {
      await start(
        tester,
        _Host(word: 'oso', endSound: (_) => SoundEffect.celebration),
      );

      await press(tester, LogicalKeyboardKey.keyO, 'o');
      await press(tester, LogicalKeyboardKey.keyS, 's');

      expect(player.played.last, SoundEffect.celebration);
    });

    testWidgets('muting with the mouse keeps the physical keyboard playing', (
      tester,
    ) async {
      await start(tester, const _Host(word: 'oso'));

      await tester.tap(find.byType(SoundToggleButton));
      await tester.pumpAndSettle();
      await press(tester, LogicalKeyboardKey.keyO, 'o');

      expect(sounds.muted, isTrue);
      expect(tester.getSemantics(key('O')), isSemantics(value: 'acierto'));
    });

    testWidgets('muted, nothing plays', (tester) async {
      await start(tester, const _Host(word: 'oso'));
      sounds.toggle();

      await press(tester, LogicalKeyboardKey.keyO, 'o');
      await press(tester, LogicalKeyboardKey.keyZ, 'z');

      expect(player.played, isEmpty);
    });
  });

  testWidgets('physical keys guess, but only letters of the keyboard', (
    tester,
  ) async {
    await start(tester, const _Host(word: 'cat', languageCode: 'en'));

    await press(tester, LogicalKeyboardKey.keyN, 'ñ');
    expect(find.text('3 misses left'), findsNothing);
    expect(find.text('Te quedan 3 fallos'), findsOneWidget);

    await press(tester, LogicalKeyboardKey.keyA, 'a');
    expect(tester.getSemantics(key('A')), isSemantics(value: 'acierto'));
  });

  testWidgets('announces each letter, and the ending instead of the last', (
    tester,
  ) async {
    final announcements = recordAnnouncements(tester);
    await start(tester, const _Host(word: 'oso'));

    await press(tester, LogicalKeyboardKey.keyO, 'o');
    await press(tester, LogicalKeyboardKey.keyZ, 'z');
    await press(tester, LogicalKeyboardKey.keyS, 's');

    expect(announcements, [
      '¡Bien! La O está 2 veces',
      'La Z no está. Te quedan 2 fallos',
      'won oso',
    ]);
  });

  testWidgets('at the end the panel replaces the keyboard and takes focus', (
    tester,
  ) async {
    await start(tester, const _Host(word: 'oso'));

    await press(tester, LogicalKeyboardKey.keyO, 'o');
    await press(tester, LogicalKeyboardKey.keyS, 's');

    expect(find.byType(LetterKey), findsNothing);
    expect(
      FocusManager.instance.primaryFocus,
      tester.state<_HostState>(find.byType(_Host)).endFocus,
    );
  });

  testWidgets('losing puts the hangman to sleep with the drawing complete', (
    tester,
  ) async {
    await start(tester, const _Host(word: 'oso'));

    for (final (k, c) in [
      (LogicalKeyboardKey.keyA, 'a'),
      (LogicalKeyboardKey.keyB, 'b'),
      (LogicalKeyboardKey.keyC, 'c'),
    ]) {
      await press(tester, k, c);
    }

    final drawing = tester.widget<HangmanDrawing>(find.byType(HangmanDrawing));
    expect((drawing.stage, drawing.mood), (12, HangmanMood.sleepy));
  });

  testWidgets('compact: the scoreboard sits above the board', (tester) async {
    await start(
      tester,
      _Host(word: 'oso', scoreboard: (_) => const Text('score')),
    );

    expect(
      tester.getRect(find.text('score')).bottom,
      lessThanOrEqualTo(tester.getRect(find.byType(HangmanDrawing)).top),
    );
  });

  testWidgets('expanded: the scoreboard sits beside the board', (tester) async {
    await start(
      tester,
      _Host(word: 'oso', scoreboard: (_) => const Text('score')),
      size: expanded,
    );

    expect(
      tester.getRect(find.text('score')).right,
      lessThanOrEqualTo(tester.getRect(key('A')).left),
    );
  });

  testWidgets('the misses left sit under the bar while playing', (
    tester,
  ) async {
    await start(tester, const _Host(word: 'oso'));

    expect(find.text('Te quedan 3 fallos'), findsOneWidget);
    expect(
      tester.getRect(find.byType(MissesLeft)).top,
      greaterThanOrEqualTo(
        tester.getRect(find.byType(SoundToggleButton)).bottom,
      ),
    );
    expect(
      tester.getRect(find.byType(MissesLeft)).bottom,
      lessThanOrEqualTo(tester.getRect(find.byType(HangmanDrawing)).top),
    );
  });

  testWidgets('a lost word shows its letters in the not-guessed slots', (
    tester,
  ) async {
    await start(tester, const _Host(word: 'oso'));
    await press(tester, LogicalKeyboardKey.keyO, 'o');
    for (final (k, c) in [
      (LogicalKeyboardKey.keyA, 'a'),
      (LogicalKeyboardKey.keyB, 'b'),
      (LogicalKeyboardKey.keyC, 'c'),
    ]) {
      await press(tester, k, c);
    }

    expect(find.byType(MissesLeft), findsNothing);
    expect(find.byKey(WordSlots.missedKey(1)), findsOneWidget);
    expect(find.byKey(WordSlots.missedKey(0)), findsNothing);
  });

  Widget scoreboardHost() => _Host(
    word: 'oso',
    scoreboard: (oneRow) => Text(oneRow ? 'one row' : 'cards'),
  );

  testWidgets('a short phone in portrait gets the scoreboard in one row', (
    tester,
  ) async {
    await start(tester, scoreboardHost(), size: const Size(360, 540));

    expect(find.text('one row'), findsOneWidget);
  });

  testWidgets('a tall phone keeps the scoreboard cards', (tester) async {
    setPhone(tester, iPhonePortrait.$1, iPhonePortrait.$2);
    await tester.pumpWidget(testApp(scoreboardHost(), sounds: sounds));
    await tester.pumpAndSettle();

    expect(find.text('cards'), findsOneWidget);
  });

  testWidgets('landscape keeps the scoreboard cards', (tester) async {
    await start(tester, scoreboardHost(), size: const Size(640, 320));

    expect(find.text('cards'), findsOneWidget);
  });

  testWidgets('the bar is the screen\'s own: leading and actions', (
    tester,
  ) async {
    setWindowSize(tester, compact);
    await tester.pumpWidget(
      testApp(
        Scaffold(
          body: HangmanRoundView(
            game: HangmanGame(
              word: const Word(text: 'oso', category: ''),
              maxMisses: 3,
            ),
            languageCode: 'es',
            onGuess: (_) => throw UnimplementedError(),
            leading: const Text('leading'),
            actions: const [Text('action')],
            endAnnouncement: (_) => '',
          ),
        ),
        sounds: sounds,
      ),
    );

    final bar = find.byType(AppTopBar);
    for (final text in ['leading', 'action']) {
      expect(
        find.descendant(of: bar, matching: find.text(text)),
        findsOneWidget,
      );
    }
  });

  group('a short phone in landscape (640×320)', () {
    testWidgets('the misses left move into the bar, once', (tester) async {
      await start(tester, const _Host(word: 'oso'), size: const Size(640, 320));

      expect(find.byType(MissesLeft), findsOneWidget);
      expect(
        find.descendant(
          of: find.byType(AppTopBar),
          matching: find.byType(MissesLeft),
        ),
        findsOneWidget,
      );
    });

    testWidgets('keys are 48 px and 9 fit in a row', (tester) async {
      await start(tester, const _Host(word: 'oso'), size: const Size(640, 320));

      final a = tester.getRect(
        find.descendant(of: key('A'), matching: find.byType(FilledButton)),
      );
      final i = tester.getRect(
        find.descendant(of: key('I'), matching: find.byType(FilledButton)),
      );
      expect(a.width, LetterKey.minSize);
      expect(i.top, a.top);
      expect(tester.takeException(), isNull);
      expect(
        tester.widget<LetterKeyboard>(find.byType(LetterKeyboard)).maxKeySize,
        LetterKey.minSize,
      );
    });
  });

  testWidgets('a roomy landscape (tablet) keeps the misses under the bar', (
    tester,
  ) async {
    await start(tester, const _Host(word: 'oso'), size: expanded);

    expect(
      find.descendant(
        of: find.byType(AppTopBar),
        matching: find.byType(MissesLeft),
      ),
      findsNothing,
    );
  });
}
