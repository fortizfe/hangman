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

  /// Short game sounds never interrupt other apps' audio: on iOS an ambient
  /// session (respects the silent switch, mixes with music), on Android no
  /// audio focus. No effect on the web.
  static Future<void> configureAudioSession() => quietly(
    'audio session',
    () => AudioPlayer.global.setAudioContext(audioContext()),
  );

  static AudioContext audioContext() {
    // `mixWithOthers` can't be combined with `respectSilence` in the config,
    // so the Android focus is set on the built context.
    final context = AudioContextConfig(respectSilence: true).build();
    return context.copy(
      android: context.android.copy(audioFocus: AndroidAudioFocus.none),
    );
  }

  Future<void> play(SoundEffect effect) => quietly(effect.name, () async {
    final player = await (_players[effect] ??= _load(effect));
    await player.stop();
    await player.resume();
  });

  Future<AudioPlayer> _load(SoundEffect effect) async {
    // No position stream: nobody reads it, and its default updater requests
    // a frame on every tick while a sound plays. ReleaseMode.stop keeps the
    // loaded sound after stop() (the default, release, frees it: Android would
    // not play it again and the web would fetch it on every letter).
    final player = _createPlayer()..positionUpdater = null;
    try {
      await player.setReleaseMode(ReleaseMode.stop);
      await player.setSource(AssetSource('sounds/${effect.name}.wav'));
      return player;
    } catch (_) {
      // Free it and forget it, so the next play tries again from scratch.
      _players.remove(effect);
      await player.dispose();
      rethrow;
    }
  }

  /// Runs [run], only logging a failure: audio never breaks the game.
  static Future<void> quietly(String what, Future<void> Function() run) async {
    try {
      await run();
    } catch (error) {
      debugPrint('Sound $what failed: $error');
    }
  }
}
