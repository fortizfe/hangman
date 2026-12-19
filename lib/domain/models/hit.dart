part of 'guess_outcome.dart';

/// The letter is in the word [count] times.
final class Hit extends GuessOutcome {
  const Hit(this.count);

  final int count;
}
