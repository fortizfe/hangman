import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// Widget tests measure text with the bundled Fredoka,
/// Playpen Sans, Jersey 10, Sniglet, Quicksand, Comic Neue, Chewy, Baloo 2 and Lilita One, not the square test font, so layout
/// checks (what fits on one line) match the app.
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  TestWidgetsFlutterBinding.ensureInitialized();
  final fredoka = FontLoader('Fredoka')
    ..addFont(rootBundle.load('assets/fonts/Fredoka-Variable.ttf'));
  await fredoka.load();
  final playpen = FontLoader('Playpen Sans')
    ..addFont(rootBundle.load('assets/fonts/PlaypenSans-Variable.ttf'));
  await playpen.load();
  final jersey = FontLoader('Jersey 10')
    ..addFont(rootBundle.load('assets/fonts/Jersey10-Regular.ttf'));
  await jersey.load();
  final sniglet = FontLoader('Sniglet')
    ..addFont(rootBundle.load('assets/fonts/Sniglet-Regular.ttf'))
    ..addFont(rootBundle.load('assets/fonts/Sniglet-ExtraBold.ttf'));
  await sniglet.load();
  final quicksand = FontLoader('Quicksand')
    ..addFont(rootBundle.load('assets/fonts/Quicksand-Variable.ttf'));
  await quicksand.load();
  final comic = FontLoader('Comic Neue')
    ..addFont(rootBundle.load('assets/fonts/ComicNeue-Bold.ttf'));
  await comic.load();
  final chewy = FontLoader('Chewy')
    ..addFont(rootBundle.load('assets/fonts/Chewy-Regular.ttf'));
  await chewy.load();
  final baloo = FontLoader('Baloo 2')
    ..addFont(rootBundle.load('assets/fonts/Baloo2-Bold.ttf'));
  await baloo.load();
  final lilita = FontLoader('Lilita One')
    ..addFont(rootBundle.load('assets/fonts/LilitaOne-Regular.ttf'));
  await lilita.load();
  await testMain();
}
