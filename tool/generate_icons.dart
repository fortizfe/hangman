// Generates the web and home-screen icons from MonsterIconPainter, with the
// theme's colours, into web/ and web/icons/. Run it after changing the icon:
//
//   flutter test tool/generate_icons.dart
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/app_palette.dart';

import 'monster_icon_painter.dart';

/// Path → (size, head scale). Maskable icons keep the head in the safe zone.
const _icons = {
  'web/favicon.png': (32, 0.7),
  'web/icons/Icon-180.png': (180, 0.62),
  'web/icons/Icon-192.png': (192, 0.62),
  'web/icons/Icon-512.png': (512, 0.62),
  'web/icons/Icon-maskable-192.png': (192, 0.5),
  'web/icons/Icon-maskable-512.png': (512, 0.5),
};

void main() {
  testWidgets('generate the icons', (tester) async {
    await tester.runAsync(() async {
      for (final MapEntry(key: path, value: (size, headScale))
          in _icons.entries) {
        final recorder = ui.PictureRecorder();
        MonsterIconPainter(
          palette: AppPalette.light,
          headScale: headScale,
        ).paint(ui.Canvas(recorder), ui.Size.square(size.toDouble()));
        final image = await recorder.endRecording().toImage(size, size);
        final png = await image.toByteData(format: ui.ImageByteFormat.png);
        File(path).writeAsBytesSync(png!.buffer.asUint8List());
      }
    });
  });
}
