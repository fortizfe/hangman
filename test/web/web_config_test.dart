import 'dart:convert';
import 'dart:io';
import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/app_palette.dart';

/// `#RRGGBB` of [color], as written in web files.
String _hex(Color color) =>
    '#${(color.toARGB32() & 0xFFFFFF).toRadixString(16).padLeft(6, '0').toUpperCase()}';

void main() {
  final html = File('web/index.html').readAsStringSync();
  final manifest = jsonDecode(
    File('web/manifest.json').readAsStringSync(),
  ) as Map<String, dynamic>;
  final light = _hex(AppPalette.light.background);
  final dark = _hex(AppPalette.dark.background);

  group('index.html', () {
    test('lays the app under the notch and home indicator', () {
      expect(
        html,
        contains(
          '<meta name="viewport" content="width=device-width, '
          'initial-scale=1.0, viewport-fit=cover">',
        ),
      );
      expect(html, isNot(contains('<!-- <meta name="viewport"')));
    });

    test('does not block pinch zoom', () {
      expect(html, isNot(contains('user-scalable=no')));
      expect(html, isNot(contains('maximum-scale')));
    });

    test('stops double-tap zoom on fast taps', () {
      expect(html, contains('touch-action: manipulation'));
    });

    test('paints the theme background before Flutter starts', () {
      expect(html, contains('background-color: $light'));
      expect(html, contains('@media (prefers-color-scheme: dark)'));
      expect(html, contains('background-color: $dark'));
    });

    test('colours the browser bar with the theme in light and dark', () {
      expect(
        html,
        contains(
          '<meta name="theme-color" content="$light" '
          'media="(prefers-color-scheme: light)">',
        ),
      );
      expect(
        html,
        contains(
          '<meta name="theme-color" content="$dark" '
          'media="(prefers-color-scheme: dark)">',
        ),
      );
    });

    test('as a home-screen app, the status bar stays readable', () {
      // black-translucent forces white status text, unreadable on the light
      // background; default keeps the system's dark-on-light / light-on-dark.
      expect(
        html,
        contains(
          '<meta name="apple-mobile-web-app-status-bar-style" '
          'content="default">',
        ),
      );
      expect(
        html,
        contains('<link rel="apple-touch-icon" href="icons/Icon-180.png">'),
      );
    });

    test('describes the game without the old kawaii style', () {
      expect(html, isNot(contains('kawaii')));
    });
  });

  group('manifest.json', () {
    test('opens standalone with the theme background', () {
      expect(manifest['display'], 'standalone');
      expect(manifest['background_color'], light);
      expect(manifest['theme_color'], light);
    });

    test('describes the game without the old kawaii style', () {
      expect(manifest['description'], isNot(contains('kawaii')));
    });
  });
}
