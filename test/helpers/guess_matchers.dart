import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/domain/models/guess_outcome.dart';

Matcher isHit(int count) => isA<Hit>().having((h) => h.count, 'count', count);

Matcher isMiss(int remaining) =>
    isA<Miss>().having((m) => m.remaining, 'remaining', remaining);
