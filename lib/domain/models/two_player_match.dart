import 'player_slot.dart';

/// Score and turns of a two-player game: one writes, the other guesses, roles
/// swap after every word and the first to [target] points wins.
class TwoPlayerMatch {
  TwoPlayerMatch({
    required String firstName,
    required String secondName,
    required this.target,
  }) : assert(targets.contains(target), 'target must be one of $targets'),
       _names = {
         PlayerSlot.first: firstName.trim(),
         PlayerSlot.second: secondName.trim(),
       };

  static const List<int> targets = [3, 5, 7];
  static const int defaultTarget = 5;
  static const int maxNameLength = 12;
  static const int maxMisses = 10;

  final int target;
  final Map<PlayerSlot, String> _names;
  final Map<PlayerSlot, int> _scores = {
    PlayerSlot.first: 0,
    PlayerSlot.second: 0,
  };
  PlayerSlot _writer = PlayerSlot.first;

  /// The name as typed, trimmed; empty when the player left it blank.
  String name(PlayerSlot player) => _names[player]!;

  int score(PlayerSlot player) => _scores[player]!;

  PlayerSlot get writer => _writer;

  PlayerSlot get guesser => _writer.other;

  PlayerSlot? get winner {
    for (final player in PlayerSlot.values) {
      if (score(player) >= target) return player;
    }
    return null;
  }

  /// Gives the word's point: to the guesser when [guessed], else to the
  /// writer. Returns who scored.
  PlayerSlot awardRound({required bool guessed}) {
    final scorer = guessed ? guesser : writer;
    _scores[scorer] = score(scorer) + 1;
    return scorer;
  }

  void nextRound() => _writer = _writer.other;

  TwoPlayerMatch rematch() => TwoPlayerMatch(
    firstName: name(PlayerSlot.first),
    secondName: name(PlayerSlot.second),
    target: target,
  );
}
