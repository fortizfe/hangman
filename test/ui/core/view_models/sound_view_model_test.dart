import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/data/repositories/sound_repository.dart';
import 'package:hangman/domain/models/sound_effect.dart';
import 'package:hangman/ui/core/view_models/sound_view_model.dart';

import '../../../helpers/fake_sound_effect_player.dart';

void main() {
  late FakeSoundEffectPlayer player;
  late SoundViewModel viewModel;

  setUp(() {
    player = FakeSoundEffectPlayer();
    viewModel = SoundViewModel(SoundRepository(player));
  });

  test('starts with sound on', () {
    expect(viewModel.muted, isFalse);
  });

  test('toggle mutes and unmutes, notifying each time', () {
    var notified = 0;
    viewModel.addListener(() => notified++);

    viewModel.toggle();
    expect(viewModel.muted, isTrue);
    viewModel.toggle();
    expect(viewModel.muted, isFalse);
    expect(notified, 2);
  });

  test('play respects mute', () async {
    await viewModel.play(SoundEffect.hit);
    viewModel.toggle();
    await viewModel.play(SoundEffect.miss);

    expect(player.played, [SoundEffect.hit]);
  });
}
