part of 'guess_outcome.dart';

/// The letter was tried before; nothing changes.
final class AlreadyTried extends GuessOutcome {
  const AlreadyTried();

  @override
  bool operator ==(Object other) => other is AlreadyTried;

  @override
  int get hashCode => (AlreadyTried).hashCode;
}
