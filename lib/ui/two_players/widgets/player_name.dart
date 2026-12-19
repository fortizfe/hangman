import '../../../domain/models/player_slot.dart';
import '../../../domain/models/two_player_match.dart';
import '../../../l10n/generated/app_localizations.dart';

/// The name to show for [player]: what they typed, or "Player 1/2" in the
/// current language when they left it blank.
String playerName(
  AppLocalizations l10n,
  TwoPlayerMatch match,
  PlayerSlot player,
) {
  final name = match.name(player);
  if (name.isNotEmpty) return name;
  return l10n.defaultPlayerName(player == PlayerSlot.first ? 1 : 2);
}

/// "Ana 2, Leo 1", for screen readers.
String scoreLine(AppLocalizations l10n, TwoPlayerMatch match) => l10n.scoreLine(
  playerName(l10n, match, PlayerSlot.first),
  match.score(PlayerSlot.first),
  playerName(l10n, match, PlayerSlot.second),
  match.score(PlayerSlot.second),
);
