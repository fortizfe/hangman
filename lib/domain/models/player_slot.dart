/// One of the two players of a two-player game.
enum PlayerSlot {
  first,
  second;

  PlayerSlot get other => this == first ? second : first;
}
