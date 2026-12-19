/// Fewest letters a word to guess can have, in one and two players.
const minWordLetters = 4;

/// A word to guess, as written in the word list (accents kept), and the
/// name of its category in the word's own language.
class Word {
  const Word({required this.text, required this.category});

  final String text;
  final String category;

  @override
  bool operator ==(Object other) =>
      other is Word && other.text == text && other.category == category;

  @override
  int get hashCode => Object.hash(text, category);

  @override
  String toString() => 'Word($text, $category)';
}
