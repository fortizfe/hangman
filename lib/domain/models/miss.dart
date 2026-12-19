part of 'guess_outcome.dart';

/// The letter is not in the word; [remaining] misses are left.
final class Miss extends GuessOutcome {
  const Miss(this.remaining);

  final int remaining;
}
