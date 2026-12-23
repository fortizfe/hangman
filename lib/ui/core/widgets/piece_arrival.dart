/// How the newest piece of a hangman drawing shows up after a miss.
enum PieceArrival {
  /// Falls into place on a spring.
  drop,

  /// Fades in where it is.
  lightUp,

  /// Is drawn where it is, stroke by stroke.
  draw,

  /// Comes down in a few steps, as in an old video game.
  hop,

  /// Falls stretched and settles with a bounce, as soft clay.
  plop,

  /// Rises into place while it fades in, as if it floated up.
  floatUp,

  /// Bursts into place, growing from small and a little past its size.
  burst,

  /// Swings into place from where it hangs, swaying a little past it.
  swing,

  /// Rolls in from the left while it appears.
  roll,

  /// Inflates like a balloon while it appears.
  inflate,
}
