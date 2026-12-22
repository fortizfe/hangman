@TestOn('browser')
library;

import 'dart:async';
import 'dart:js_interop';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/data/services/web_audio_sound_effect_player.dart';
import 'package:hangman/domain/models/sound_effect.dart';
import 'package:web/web.dart' as web;

const _rate = 22050;
const _length = 100;

/// A mono 16-bit WAV holding the same value (a quarter of full scale).
ByteData _wav() {
  final data = ByteData(44 + _length * 2);
  void text(int at, String value) {
    for (var i = 0; i < value.length; i++) {
      data.setUint8(at + i, value.codeUnitAt(i));
    }
  }

  void u32(int at, int value) => data.setUint32(at, value, Endian.little);
  void u16(int at, int value) => data.setUint16(at, value, Endian.little);

  text(0, 'RIFF');
  u32(4, 36 + _length * 2);
  text(8, 'WAVEfmt ');
  u32(16, 16);
  u16(20, 1);
  u16(22, 1);
  u32(24, _rate);
  u32(28, _rate * 2);
  u16(32, 2);
  u16(34, 16);
  text(36, 'data');
  u32(40, _length * 2);
  for (var i = 0; i < _length; i++) {
    data.setInt16(44 + i * 2, 8192, Endian.little);
  }
  return data;
}

/// An offline context renders what would be heard, without speakers.
web.OfflineAudioContext _offline() =>
    web.OfflineAudioContext(1.toJS, _length, _rate);

Future<double> _peak(web.OfflineAudioContext context) async {
  final rendered = await context.startRendering().toDart;
  return rendered
      .getChannelData(0)
      .toDart
      .reduce((a, b) => a.abs() > b.abs() ? a : b);
}

void main() {
  test('loads every effect once, before the first play', () async {
    final asked = <String>[];
    final context = _offline();
    final sounds = WebAudioSoundEffectPlayer(
      createContext: () => context,
      load: (key) async {
        asked.add(key);
        return _wav();
      },
    );

    expect(asked, [
      for (final effect in SoundEffect.values)
        'assets/sounds/${effect.name}.wav',
    ]);

    await sounds.play(SoundEffect.hit);
    await sounds.play(SoundEffect.hit);
    expect(asked, hasLength(SoundEffect.values.length));
  });

  test('repeating an effect restarts it instead of stacking copies', () async {
    final context = _offline();
    final sounds = WebAudioSoundEffectPlayer(
      createContext: () => context,
      load: (_) async => _wav(),
    );

    await sounds.play(SoundEffect.hit);
    await sounds.play(SoundEffect.hit);

    expect(await _peak(context), closeTo(0.25, 0.01));
  });

  test('play unlocks a suspended context without waiting to load', () async {
    final context = web.AudioContext();
    addTearDown(() => context.close().toDart);
    await context.suspend().toDart;
    // Never loads: a resume() behind an await would never run.
    final sounds = WebAudioSoundEffectPlayer(
      createContext: () => context,
      load: (_) => Completer<ByteData>().future,
    );

    unawaited(sounds.play(SoundEffect.hit));
    for (var i = 0; i < 100 && context.state != 'running'; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 20));
    }

    expect(context.state, 'running');
  });

  test('a sound that cannot load is ignored and tried again later', () async {
    var fail = true;
    final context = _offline();
    final sounds = WebAudioSoundEffectPlayer(
      createContext: () => context,
      load: (_) async => fail ? throw Exception('offline') : _wav(),
    );

    await expectLater(sounds.play(SoundEffect.lose), completes);
    fail = false;
    await sounds.play(SoundEffect.lose);

    expect(await _peak(context), closeTo(0.25, 0.01));
  });

  test('a browser without Web Audio never breaks the game', () async {
    final sounds = WebAudioSoundEffectPlayer(
      createContext: () => throw Exception('not supported'),
      load: (_) async => _wav(),
    );

    await expectLater(sounds.play(SoundEffect.win), completes);
  });
}
