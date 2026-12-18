part of 'guess_outcome.dart';

/// The letter is in the word [count] times.
final class Hit extends GuessOutcome {
  const Hit(this.count);

  final int count;

  @override
  bool operator ==(Object other) => other is Hit && other.count == count;

  @override
  int get hashCode => count.hashCode;

  @override
  String toString() => 'Hit($count)';
}
