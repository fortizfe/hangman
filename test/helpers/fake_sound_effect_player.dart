import 'package:hangman/data/services/sound_effect_player.dart';
import 'package:hangman/domain/models/sound_effect.dart';

/// Records the effects instead of playing them.
class FakeSoundEffectPlayer implements SoundEffectPlayer {
  final played = <SoundEffect>[];

  @override
  Future<void> play(SoundEffect effect) async => played.add(effect);
}
