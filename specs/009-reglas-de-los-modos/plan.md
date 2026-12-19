# 009 · Modos con reglas que sí cambian la dificultad — plan

## Ficheros

| Fichero | Cambio |
|---|---|
| `lib/domain/models/word_difficulty.dart` (nuevo) | Funciones puras, sin clases. `int guessingMisses(String text, String languageCode)` es la puntuación de la spec, con los dos órdenes de frecuencia como `const` privados. `Map<Difficulty, List<Word>> splitByDifficulty(List<Word> words, String languageCode)` descarta las palabras de menos de `minWordLetters`, ordena por (puntuación, texto) y corta en tercios. |
| `lib/domain/models/difficulty.dart` | Sin `minLetters`, `maxLetters` ni `matches`. `easy(maxMisses: 12, showsHint: true)`, `medium(9, true)`, `hard(6, false)`. Se queda `fromName`. |
| `lib/domain/models/word.dart` | `const minWordLetters = 4;`, la regla común a un jugador y a dos jugadores. |
| `lib/domain/models/secret_word.dart` | `_minLetters` pasa a ser `minWordLetters`; el máximo sigue en 12. |
| `lib/data/repositories/word_repository.dart` | La caché pasa de `Map<String, List<Word>>` a `Map<String, Map<Difficulty, List<Word>>>`: al cargar un idioma se reparte una sola vez con `splitByDifficulty`. Lo demás no cambia (sin repetir, `StateError` si el modo está vacío, reintenta si falla la carga). |
| `lib/l10n/app_es.arb`, `app_en.arb` (+ `generated/`) | `difficultyDetails` pasa a `{misses}` + `{difficulty}` con `select`: `"{misses} fallos · {difficulty, select, easy{con pista} medium{pista por 1 fallo} other{sin pista}}"` (y EN). `wordErrorTooShort` dice 4. Se regenera con `flutter gen-l10n`. |
| `lib/ui/one_player/widgets/difficulty_screen.dart` | `l10n.difficultyDetails(d.maxMisses, d.name)`. |
| `CLAUDE.md`, `README.md` | Qué define cada modo (letras, fallos y pista), y el banco (puntuado y en tercios). |

Nada cambia en `HangmanGame`, `GameViewModel`, `GameScreen`, `HintChip` ni
el dibujo: ya reciben `maxMisses` y `showsHint` de `Difficulty`.

## Datos
Las palabras siguen en `assets/words/{es,en}.json`, sin campos nuevos. El
reparto se calcula en memoria al cargar cada idioma: unas 140 palabras ahora y
300 tras HU-03, cada una con un bucle de 27 letras como mucho. Cuesta
microsegundos y no merece caché ni precálculo.

## Tests (test-first)
- `test/domain/models/word_difficulty_test.dart` (nuevo):
  - puntuaciones conocidas: «rana» puntúa 3, «kiwi» puntúa más que
    «dinosaurio», y «sandía» = «sandia» (los acentos no cuentan);
  - EN usa su propio orden: «horse» puntúa 4 en EN;
  - «ñ» cuenta como una letra de ES;
  - el reparto descarta las palabras de 3 letras, sale en tercios
    (`n ~/ 3`), con cada palabra en un solo modo, y desempata
    alfabéticamente.
- `test/domain/models/difficulty_test.dart`: reglas `(maxMisses, showsHint)`
  = `(12, true)`, `(9, true)`, `(6, false)`; se borra el test de `matches`.
- `test/data/repositories/word_repository_test.dart`: lo mismo que hoy con
  un banco falso de palabras de puntuación conocida (fácil, medio y difícil
  distintos), más que no se reparten las de 3 letras.
- `test/data/word_lists_test.dart`: la señal de éxito con los JSON reales.
  Para cada idioma, cada modo tiene al menos 40 palabras y la media de
  `guessingMisses` crece de fácil a medio y de medio a difícil. Sustituye a
  «at least 20 words per difficulty».
- `test/ui/one_player/difficulty_screen_test.dart`: los textos nuevos en ES y
  EN; las guías de a11y, el texto al 200 % y el iPhone sin scroll siguen como
  están.
- `test/domain/models/secret_word_test.dart`: «sol» da `tooShort` y «gato» se
  acepta. Los tests de dos jugadores que usan «oso»
  (`two_player_view_model_test.dart`) pasan a «osos» si validan la palabra.
- `integration_test/one_player_test.dart`: sigue jugando a fácil con los JSON
  reales (se ejecuta en el simulador en la revisión).

## Alternativas descartadas
- Guardar la dificultad en el JSON: se desincroniza al editar el banco, y la
  puntuación se calcula sola.
- Umbrales fijos de puntuación por modo: con bancos distintos por idioma
  dejarían modos descompensados o vacíos. Los tercios siempre reparten bien.
- Un adivinador que tiene en cuenta los huecos ya destapados: con un banco de
  140 palabras se lo sabe todo (falla menos de 1 vez de media) y no se parece
  a un niño.
- Una clase `WordDifficulty` o un servicio aparte: son dos funciones puras
  sin estado, como `validateSecretWord`.
- Tres claves ARB, una por pista: con un `select` basta una.

ponytail: el texto de la pista se elige por el nombre del modo en el ARB,
mientras `Difficulty` solo tiene `showsHint`. HU-02 cambiará `showsHint` por
una regla de pista con tres valores, y entonces el `select` usará esa regla.
