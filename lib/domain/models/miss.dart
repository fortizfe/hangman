part of 'guess_outcome.dart';

/// The letter is not in the word; [remaining] misses are left.
final class Miss extends GuessOutcome {
  const Miss(this.remaining);

  final int remaining;

  @override
  bool operator ==(Object other) =>
      other is Miss && other.remaining == remaining;

  @override
  int get hashCode => remaining.hashCode;

  @override
  String toString() => 'Miss($remaining)';
}
