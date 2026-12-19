import '../../domain/models/sound_effect.dart';
import '../services/sound_effect_player.dart';

/// Source of truth for sound during one visit: on by default, and nothing
/// plays while muted. Not persisted.
class SoundRepository {
  SoundRepository(this._player);

  final SoundEffectPlayer _player;

  bool muted = false;

  Future<void> play(SoundEffect effect) async {
    if (muted) return;
    await _player.play(effect);
  }
}
