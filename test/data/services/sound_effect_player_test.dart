import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/data/services/sound_effect_player.dart';
import 'package:hangman/domain/models/sound_effect.dart';

/// An AudioPlayer that records what it was asked to do, and can fail.
class _RecordingAudioPlayer extends Fake implements AudioPlayer {
  _RecordingAudioPlayer({this.failOn});

  final String? failOn;
  final calls = <String>[];

  Future<void> _record(String call) async {
    calls.add(call);
    if (call == failOn) throw Exception('NotAllowedError');
  }

  @override
  set positionUpdater(PositionUpdater? updater) =>
      calls.add(updater == null ? 'no position updates' : 'position updates');

  @override
  Future<void> setReleaseMode(ReleaseMode mode) =>
      _record('release mode ${mode.name}');

  @override
  Future<void> dispose() => _record('dispose');

  @override
  Future<void> setSource(Source source) =>
      _record('source ${(source as AssetSource).path}');

  @override
  Future<void> stop() => _record('stop');

  @override
  Future<void> resume() => _record('resume');
}

void main() {
  test('loads each effect once and restarts it on every play', () async {
    final created = <_RecordingAudioPlayer>[];
    final sounds = SoundEffectPlayer(
      createPlayer: () {
        final player = _RecordingAudioPlayer();
        created.add(player);
        return player;
      },
    );

    await sounds.play(SoundEffect.hit);
    await sounds.play(SoundEffect.hit);
    await sounds.play(SoundEffect.miss);

    expect(created, hasLength(2), reason: 'one player per effect');
    expect(created.first.calls, [
      'no position updates',
      'release mode stop',
      'source sounds/hit.wav',
      'stop',
      'resume',
      'stop',
      'resume',
    ]);
    expect(created.last.calls, [
      'no position updates',
      'release mode stop',
      'source sounds/miss.wav',
      'stop',
      'resume',
    ]);
  });

  test('a sound that cannot play is ignored, never thrown', () async {
    final sounds = SoundEffectPlayer(
      createPlayer: () => _RecordingAudioPlayer(failOn: 'resume'),
    );

    await expectLater(sounds.play(SoundEffect.win), completes);
  });

  test(
    'a sound that cannot load is freed, ignored and tried again later',
    () async {
      final created = <_RecordingAudioPlayer>[];
      final sounds = SoundEffectPlayer(
        createPlayer: () {
          final player = _RecordingAudioPlayer(
            failOn: created.isEmpty ? 'source sounds/lose.wav' : null,
          );
          created.add(player);
          return player;
        },
      );

      await expectLater(sounds.play(SoundEffect.lose), completes);
      await sounds.play(SoundEffect.lose);

      expect(created, hasLength(2));
      expect(created.first.calls.last, 'dispose');
    },
  );

  group('audio session', () {
    test('Android: no audio focus, so other apps keep their music', () {
      expect(
        SoundEffectPlayer.audioContext().android.audioFocus,
        AndroidAudioFocus.none,
      );
    });

    test('iOS: ambient, so the silent switch mutes the game', () {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);

      expect(
        SoundEffectPlayer.audioContext().iOS.category,
        AVAudioSessionCategory.ambient,
      );
    });
  });
}
