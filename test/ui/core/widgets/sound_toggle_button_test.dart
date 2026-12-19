import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/data/repositories/sound_repository.dart';
import 'package:hangman/ui/core/view_models/sound_view_model.dart';
import 'package:hangman/ui/core/widgets/sound_toggle_button.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/fake_sound_effect_player.dart';
import '../../../helpers/test_app.dart';

void main() {
  late SoundViewModel sounds;

  setUp(
    () => sounds = SoundViewModel(SoundRepository(FakeSoundEffectPlayer())),
  );

  Widget button({Locale locale = const Locale('es')}) => testApp(
    const Center(child: SoundToggleButton()),
    locale: locale,
    sounds: sounds,
  );

  testWidgets('sound on: speaker icon, state and action for screen readers', (
    tester,
  ) async {
    await tester.pumpWidget(button());

    expect(find.byIcon(Icons.volume_up_rounded), findsOneWidget);
    expect(
      tester.getSemantics(find.byType(SoundToggleButton)),
      isSemantics(
        label: 'Sonido activado',
        hint: 'Silenciar',
        isButton: true,
        hasTapAction: true,
      ),
    );
  });

  testWidgets('tapping mutes, and tapping again turns sound back on', (
    tester,
  ) async {
    await tester.pumpWidget(button());

    await tester.tap(find.byType(SoundToggleButton));
    await tester.pump();
    expect(sounds.muted, isTrue);
    expect(find.byIcon(Icons.volume_off_rounded), findsOneWidget);
    expect(
      tester.getSemantics(find.byType(SoundToggleButton)),
      isSemantics(label: 'Sonido desactivado', hint: 'Activar sonido'),
    );

    await tester.tap(find.byType(SoundToggleButton));
    await tester.pump();
    expect(sounds.muted, isFalse);
  });

  testWidgets('the screen reader tap toggles too', (tester) async {
    await tester.pumpWidget(button());

    tester.semantics.tap(find.semantics.byLabel('Sonido activado'));
    await tester.pump();

    expect(sounds.muted, isTrue);
  });

  testWidgets('keyboard: Tab then Enter or Space', (tester) async {
    await tester.pumpWidget(button());

    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump();
    expect(sounds.muted, isTrue);

    await tester.sendKeyEvent(LogicalKeyboardKey.space);
    await tester.pump();
    expect(sounds.muted, isFalse);
  });

  testWidgets('in English', (tester) async {
    await tester.pumpWidget(button(locale: const Locale('en')));

    expect(
      tester.getSemantics(find.byType(SoundToggleButton)),
      isSemantics(label: 'Sound on', hint: 'Mute'),
    );
  });

  testWidgets('at least 48×48 even on desktop web, and accessible', (
    tester,
  ) async {
    await tester.pumpWidget(button());

    final size = tester.getSize(find.byType(SoundToggleButton));
    expect(size.width, greaterThanOrEqualTo(48));
    expect(size.height, greaterThanOrEqualTo(48));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    await expectLater(tester, meetsGuideline(textContrastGuideline));
  }, variant: TargetPlatformVariant.only(TargetPlatform.macOS));
}
