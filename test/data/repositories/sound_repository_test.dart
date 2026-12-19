import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/data/repositories/sound_repository.dart';
import 'package:hangman/domain/models/sound_effect.dart';

import '../../helpers/fake_sound_effect_player.dart';

void main() {
  late FakeSoundEffectPlayer player;
  late SoundRepository repository;

  setUp(() {
    player = FakeSoundEffectPlayer();
    repository = SoundRepository(player);
  });

  test('sound starts on (nothing is remembered between visits)', () {
    expect(repository.muted, isFalse);
  });

  test('plays each effect through the player', () async {
    await repository.play(SoundEffect.hit);
    await repository.play(SoundEffect.celebration);

    expect(player.played, [SoundEffect.hit, SoundEffect.celebration]);
  });

  test('muted, nothing plays; unmuted again, it plays', () async {
    repository.muted = true;
    await repository.play(SoundEffect.miss);
    expect(player.played, isEmpty);

    repository.muted = false;
    await repository.play(SoundEffect.miss);
    expect(player.played, [SoundEffect.miss]);
  });
}
