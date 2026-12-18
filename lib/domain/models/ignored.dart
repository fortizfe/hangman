part of 'guess_outcome.dart';

/// Not a letter, or the game is over; nothing changes.
final class Ignored extends GuessOutcome {
  const Ignored();

  @override
  bool operator ==(Object other) => other is Ignored;

  @override
  int get hashCode => (Ignored).hashCode;
}
