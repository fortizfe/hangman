import 'dart:js_interop';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:web/web.dart' as web;

import '../../domain/models/sound_effect.dart';
import 'sound_effect_player.dart';

/// The player of the web build (see `create_sound_effect_player.dart`).
SoundEffectPlayer createSoundEffectPlayer() => WebAudioSoundEffectPlayer();

/// Plays the sound effects with Web Audio, which starts at once: every effect
/// is downloaded and decoded up front, in a single audio context.
///
/// Same rules as [SoundEffectPlayer]: repeating an effect restarts it, and
/// audio never breaks the game.
class WebAudioSoundEffectPlayer implements SoundEffectPlayer {
  /// [createContext] and [load] are replaced only by tests.
  WebAudioSoundEffectPlayer({
    web.BaseAudioContext Function()? createContext,
    Future<ByteData> Function(String key)? load,
  }) : _createContext = createContext ?? (() => web.AudioContext()),
       _load = load ?? rootBundle.load {
    for (final effect in SoundEffect.values) {
      _quietly(effect, () => _buffer(effect));
    }
  }

  final web.BaseAudioContext Function() _createContext;
  final Future<ByteData> Function(String key) _load;
  late final web.BaseAudioContext _context = _createContext();
  final _buffers = <SoundEffect, Future<web.AudioBuffer>>{};
  final _sources = <SoundEffect, web.AudioBufferSourceNode>{};

  @override
  Future<void> play(SoundEffect effect) => _quietly(effect, () async {
    // Before any await: Safari only unlocks audio inside the user's gesture.
    // Not awaited: the source starts as soon as the context runs.
    if (_context.state != 'running') {
      (_context as web.AudioContext).resume().toDart.ignore();
    }
    final buffer = await _buffer(effect);
    _sources[effect]?.stop();
    _sources[effect] = _context.createBufferSource()
      ..buffer = buffer
      ..connect(_context.destination)
      ..start();
  });

  Future<web.AudioBuffer> _buffer(SoundEffect effect) =>
      _buffers[effect] ??= _decode(effect);

  Future<web.AudioBuffer> _decode(SoundEffect effect) async {
    try {
      final data = await _load('assets/sounds/${effect.name}.wav');
      // A copy: decoding takes the bytes away from whoever owns them.
      final bytes = Uint8List.fromList(
        data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes),
      );
      return await _context.decodeAudioData(bytes.buffer.toJS).toDart;
    } catch (_) {
      // Forget it, so the next play tries again.
      _buffers.remove(effect);
      rethrow;
    }
  }

  static Future<void> _quietly(
    SoundEffect effect,
    Future<void> Function() run,
  ) async {
    try {
      await run();
    } catch (error) {
      debugPrint('Sound ${effect.name} failed: $error');
    }
  }
}
