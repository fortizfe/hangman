# 011 · Banco ampliado a unas 300 palabras por idioma — plan

## Ficheros

| Fichero | Cambio |
|---|---|
| `assets/words/es.json`, `assets/words/en.json` | Reescritos: mismas 7 categorías y en el mismo orden; unas 300 palabras por idioma; sin palabras de 3 letras. |
| `test/data/word_lists_test.dart` | Mínimos nuevos: 270 por idioma, las 7 categorías con sus nombres de hoy y al menos 25 palabras en cada una, de 4 a 12 letras y al menos 90 por modo. Se mantienen la media creciente, sin repetidas, solo letras del teclado y EN sin «ñ». |
| `test/ui/one_player/game_screen_test.dart` | Test de HU-02: medio, se pide la pista, se cambia a `en`, sale «Hint: Animales» y siguen quedando 8 fallos. |
| `README.md` | Las reglas del banco: de 4 a 12 letras, y 90 por modo en lugar de 40. |

Sin cambios de código en `lib/`.

## Cómo se equilibran los modos
Las palabras se escriben por categoría. Un script de usar y tirar, en el
scratchpad y fuera del repo, calcula `guessingMisses` (el mismo algoritmo de
`word_difficulty.dart`) y el reparto en tercios. Si un modo baja de 90 palabras
o las medias no crecen, se cambian palabras hasta que cumpla. La fuente de
verdad es `word_lists_test`, que usa el código real.

## Tests (test-first)
1. Se suben los mínimos de `word_lists_test`, que queda en rojo con el banco
   actual (unas 140 palabras y algunas de 3 letras).
2. Se reescriben los JSON hasta que pase.
3. `integration_test/one_player_test.dart` (fácil con los JSON reales) en el
   simulador.

## Alternativas descartadas
- Traducciones paralelas: palabras forzadas y modos peor repartidos (usuario).
- Un campo de dificultad en el JSON: ya descartado en 009.
