// Generates the game's sound effects into assets/sounds/ as short mono
// 16-bit PCM WAV files. Pure synthesis (soft sine tones with an envelope), so
// the sounds are our own work, published as CC0.
//
//   dart run tool/generate_sounds.dart
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

const sampleRate = 22050;
const peak = 0.35;

/// One note: frequency in Hz, when it starts and how long it rings (seconds).
typedef Note = ({double hz, double start, double length});

// Note frequencies (equal temperament).
const c5 = 523.25, e5 = 659.25, g5 = 783.99;
const c6 = 1046.50, e6 = 1318.51, g6 = 1567.98, c7 = 2093.00;

final effects = <String, (List<Note>, double)>{
  // Two quick rising notes: "pling-pling".
  'hit': (
    [(hz: c6, start: 0, length: 0.12), (hz: e6, start: 0.07, length: 0.18)],
    0.26,
  ),
  // One soft low "boop" that drops a little.
  'miss': ([(hz: 220, start: 0, length: 0.22)], 0.24),
  // Rising arpeggio.
  'win': (
    [
      (hz: c5, start: 0, length: 0.16),
      (hz: e5, start: 0.09, length: 0.16),
      (hz: g5, start: 0.18, length: 0.16),
      (hz: c6, start: 0.27, length: 0.28),
    ],
    0.56,
  ),
  // Two gentle falling notes (a major third, never dissonant).
  'lose': (
    [(hz: e5, start: 0, length: 0.22), (hz: c5, start: 0.18, length: 0.34)],
    0.54,
  ),
  // Longer, brighter arpeggio with a sparkle on top.
  'celebration': (
    [
      (hz: c5, start: 0, length: 0.14),
      (hz: e5, start: 0.07, length: 0.14),
      (hz: g5, start: 0.14, length: 0.14),
      (hz: c6, start: 0.21, length: 0.14),
      (hz: e6, start: 0.28, length: 0.14),
      (hz: g6, start: 0.35, length: 0.2),
      (hz: c7, start: 0.42, length: 0.36),
    ],
    0.8,
  ),
};

void main() {
  for (final MapEntry(key: name, value: (notes, seconds)) in effects.entries) {
    final samples = Float64List((seconds * sampleRate).round());
    for (final note in notes) {
      _addNote(samples, note, drop: name == 'miss');
    }
    File('assets/sounds/$name.wav').writeAsBytesSync(_wav(samples));
    stdout.writeln('assets/sounds/$name.wav  ${seconds}s');
  }
}

void _addNote(Float64List out, Note note, {required bool drop}) {
  final first = (note.start * sampleRate).round();
  final count = (note.length * sampleRate).round();
  const attack = 0.006;
  var phase = 0.0;
  for (var i = 0; i < count && first + i < out.length; i++) {
    final t = i / sampleRate;
    final progress = t / note.length;
    // A short fade-in avoids clicks; the exponential tail rings out softly.
    final envelope =
        math.min(1, t / attack) * math.exp(-4 * progress) * (1 - progress);
    final hz = drop ? note.hz * (1 - 0.25 * progress) : note.hz;
    phase += 2 * math.pi * hz / sampleRate;
    // A touch of the octave makes it rounder, like a toy xylophone.
    final tone = math.sin(phase) + 0.25 * math.sin(2 * phase);
    out[first + i] += envelope * tone / 1.25;
  }
}

Uint8List _wav(Float64List samples) {
  final data = ByteData(44 + samples.length * 2);
  void tag(int at, String text) {
    for (var i = 0; i < 4; i++) {
      data.setUint8(at + i, text.codeUnitAt(i));
    }
  }

  tag(0, 'RIFF');
  data.setUint32(4, 36 + samples.length * 2, Endian.little);
  tag(8, 'WAVE');
  tag(12, 'fmt ');
  data
    ..setUint32(16, 16, Endian.little) // fmt chunk size
    ..setUint16(20, 1, Endian.little) // PCM
    ..setUint16(22, 1, Endian.little) // mono
    ..setUint32(24, sampleRate, Endian.little)
    ..setUint32(28, sampleRate * 2, Endian.little) // byte rate
    ..setUint16(32, 2, Endian.little) // block align
    ..setUint16(34, 16, Endian.little); // bits per sample
  tag(36, 'data');
  data.setUint32(40, samples.length * 2, Endian.little);
  for (var i = 0; i < samples.length; i++) {
    final value = (samples[i].clamp(-1.0, 1.0) * peak * 32767).round();
    data.setInt16(44 + i * 2, value, Endian.little);
  }
  return data.buffer.asUint8List();
}
