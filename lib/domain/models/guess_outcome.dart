part 'hit.dart';
part 'miss.dart';
part 'already_tried.dart';
part 'ignored.dart';

/// What happened when the player tried a letter.
sealed class GuessOutcome {
  const GuessOutcome();
}
