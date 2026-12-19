import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';

import '../../domain/models/sound_effect.dart';

/// Plays the bundled sound effects (`assets/sounds/<effect>.wav`).
///
/// One player per effect: repeating an effect restarts it instead of stacking
/// copies. Audio never breaks the game: any failure (asset missing, browser
/// blocking audio) is only logged in debug builds.
class SoundEffectPlayer {
  SoundEffectPlayer({AudioPlayer Function()? createPlayer})
    : _createPlayer = createPlayer ?? AudioPlayer.new;

  final AudioPlayer Function() _createPlayer;
  final _players = <SoundEffect, Future<AudioPlayer>>{};

  /// Short game sounds: on iOS they respect the silent switch and mix with
  /// other apps' audio (ambient session). No effect on the web.
  static Future<void> configureAudioSession() => _quietly(
    'audio session',
    () => AudioPlayer.global.setAudioContext(
      AudioContextConfig(respectSilence: true).build(),
    ),
  );

  Future<void> play(SoundEffect effect) => _quietly(effect.name, () async {
    final player = await (_players[effect] ??= _load(effect));
    await player.stop();
    await player.resume();
  });

  Future<AudioPlayer> _load(SoundEffect effect) async {
    // No position stream: nobody reads it, and its default updater requests
    // a frame on every tick while a sound plays.
    final player = _createPlayer()..positionUpdater = null;
    try {
      await player.setSource(AssetSource('sounds/${effect.name}.wav'));
      return player;
    } catch (_) {
      // Forget it so the next play tries again.
      _players.remove(effect);
      rethrow;
    }
  }

  static Future<void> _quietly(String what, Future<void> Function() run) async {
    try {
      await run();
    } catch (error) {
      debugPrint('Sound $what failed: $error');
    }
  }
}
