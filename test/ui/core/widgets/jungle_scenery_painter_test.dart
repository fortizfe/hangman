import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/widgets/jungle_scenery_painter.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  const leaf = Color(0xFFC3E1B6);

  List<Invocation> leaves(Size size) {
    final canvas = TestRecordingCanvas();
    const JungleSceneryPainter(leaf).paint(canvas, size);
    return [
      for (final call in canvas.invocations)
        if (call.invocation.memberName == #drawPath) call.invocation,
    ];
  }

  Rect bounds(Invocation call) =>
      (call.positionalArguments[0] as Path).getBounds();

  test('six leaves, all of them reaching into the screen', () {
    const size = Size(390, 844);
    final drawn = leaves(size);

    expect(drawn, hasLength(6));
    for (final call in drawn) {
      expect(bounds(call).overlaps(Offset.zero & size), isTrue);
    }
  });

  test('the leaves keep their size and spread over a wider screen', () {
    final phone = leaves(const Size(390, 760)).map(bounds).toList();
    final tablet = leaves(const Size(1180, 820)).map(bounds).toList();

    for (var i = 0; i < 6; i++) {
      expect(tablet[i].width, closeTo(phone[i].width, 0.01));
      expect(tablet[i].height, closeTo(phone[i].height, 0.01));
    }
    expect(tablet[1].center.dx, greaterThan(1000));
  });

  test('repaints only when the colour changes', () {
    const painter = JungleSceneryPainter(leaf);

    expect(painter.shouldRepaint(const JungleSceneryPainter(leaf)), isFalse);
    expect(
      painter.shouldRepaint(const JungleSceneryPainter(Color(0xFF1E482C))),
      isTrue,
    );
  });
}
