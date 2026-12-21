import 'dart:ui';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/widgets/staged_hangman_painter.dart';

/// Draws nothing: each piece only writes its number in [log].
class _Recording extends StagedHangmanPainter {
  _Recording({required super.stage, required this.log, super.newPieceDrop});

  final List<int> log;

  @override
  List<VoidCallback> pieces(Canvas canvas) => [
    for (var i = 1; i <= StagedHangmanPainter.stages; i++) () => log.add(i),
  ];
}

void paint(CustomPainter painter) {
  final recorder = PictureRecorder();
  painter.paint(Canvas(recorder), const Size(200, 240));
  recorder.endRecording();
}

void main() {
  test('stage 0 draws nothing', () {
    final log = <int>[];
    paint(_Recording(stage: 0, log: log));
    expect(log, isEmpty);
  });

  test('a stage draws every piece up to it, in order, the newest last', () {
    final log = <int>[];
    paint(_Recording(stage: 4, log: log));
    expect(log, [1, 2, 3, 4]);
  });

  test('the complete figure draws the twelve pieces', () {
    final log = <int>[];
    paint(_Recording(stage: StagedHangmanPainter.stages, log: log));
    expect(log, [for (var i = 1; i <= 12; i++) i]);
  });

  test('a stage past the last is refused', () {
    expect(
      () => _Recording(stage: 13, log: []),
      throwsA(isA<AssertionError>()),
    );
  });

  test('repaints when the stage or the new piece changes', () {
    final base = _Recording(stage: 3, log: []);
    expect(base.shouldRepaint(_Recording(stage: 3, log: [])), isFalse);
    expect(base.shouldRepaint(_Recording(stage: 4, log: [])), isTrue);
    expect(
      base.shouldRepaint(_Recording(stage: 3, log: [], newPieceDrop: 2)),
      isTrue,
    );
  });
}
