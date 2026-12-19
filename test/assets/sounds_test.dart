import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/domain/models/sound_effect.dart';

/// Guards the bundled sounds: playable everywhere (PCM WAV), short, licensed.
void main() {
  for (final effect in SoundEffect.values) {
    test('${effect.name}.wav is a short mono 16-bit PCM WAV', () {
      final bytes = File('assets/sounds/${effect.name}.wav').readAsBytesSync();
      final data = ByteData.sublistView(bytes);
      String tag(int at) => String.fromCharCodes(bytes.sublist(at, at + 4));

      expect(tag(0), 'RIFF');
      expect(tag(8), 'WAVE');
      expect(tag(12), 'fmt ');
      expect(data.getUint16(20, Endian.little), 1, reason: 'PCM');
      expect(data.getUint16(22, Endian.little), 1, reason: 'mono');
      expect(data.getUint16(34, Endian.little), 16, reason: '16 bits');
      expect(tag(36), 'data');

      final sampleRate = data.getUint32(24, Endian.little);
      final samples = data.getUint32(40, Endian.little) ~/ 2;
      final seconds = samples / sampleRate;
      expect(seconds, greaterThan(0.05));
      expect(seconds, lessThan(1), reason: 'every effect lasts under 1 s');
    });
  }

  test('the sounds carry their licence', () {
    expect(
      File('assets/sounds/LICENSE.md').readAsStringSync(),
      contains('CC0'),
    );
  });
}
