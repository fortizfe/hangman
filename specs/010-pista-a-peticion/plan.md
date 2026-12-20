# 010 · Pista a petición en el modo medio — plan

## Ficheros

| Fichero | Cambio |
|---|---|
| `lib/domain/models/hint_rule.dart` (nuevo) | `enum HintRule { shown, onRequest, none }`. |
| `lib/domain/models/difficulty.dart` | `showsHint` pasa a `hint`: fácil `shown`, medio `onRequest` y difícil `none`. |
| `lib/domain/models/hangman_game.dart` | `hintTaken`. `canTakeHint` = `!isOver && !hintTaken && remainingMisses > 1`. `bool takeHint()` devuelve `false` si no se puede. `misses` = letras falladas + 1 si se pidió la pista, así que `remainingMisses`, `isLost` y el dibujo lo cuentan sin cambios. |
| `lib/ui/one_player/view_models/game_view_model.dart` | `bool takeHint()` (solo con la partida en juego; si la da, avisa a los listeners), `showsCategory` (`shown`, u `onRequest` ya pedida) y `offersHint` (`onRequest`, sin pedir y en juego). |
| `lib/ui/one_player/widgets/hint_button.dart` (nuevo) | `HintButton({required enabled, required onPressed})`: `BlockPressable(enabled)` + `FilledButton.icon` de 48 px de alto, con radio `radiusControl` y contorno de 3 px (como `LetterKey` y `HintChip`). Activo: girasol/`onPiece` con `lightbulb_rounded` y «Pista (−1 fallo)». Desactivado: `muted`/`ink` y «Te queda solo 1 fallo». |
| `lib/ui/one_player/widgets/game_screen.dart` | En la barra: `HintChip` si `vm.showsCategory`, `HintButton` si `vm.offersHint`. Al pulsar: `vm.takeHint()` y, si la da, el anuncio `'${l10n.hint(c)}. ${l10n.missesLeft(n)}'` y `SoundEffect.miss`. |
| `lib/ui/one_player/widgets/difficulty_screen.dart` + ARB | El `select` de `difficultyDetails` pasa a usar `difficulty.hint.name` (`shown` / `onRequest` / otro). Así se paga el `ponytail:` de 009. ARB nuevos: `hintButton` y `hintUnavailable`, en ES y EN. |

`HangmanRoundView` y la partida de dos jugadores no cambian. Dos jugadores
nunca llama a `takeHint`.

## Foco
Al quitar el botón enfocado, Flutter devuelve el foco al nodo que lo tenía
antes dentro del mismo scope, que es el `Focus` del teclado de
`HangmanRoundView`. Un test lo comprueba: Tab hasta el botón, Enter, y luego
la tecla «A» se juega. Si no se cumpliera, `HangmanRoundView` expondría su
`FocusNode` para pedirlo de nuevo.

## Tests (test-first)
- `hangman_game_test`:
  - pedir la pista suma un fallo y se ve en `remainingMisses`;
  - no se puede dos veces, ni con 1 fallo restante, ni con la partida
    terminada;
  - la pista sola nunca hace perder.
- `difficulty_test`: `hint` por modo.
- `game_view_model_test`:
  - `takeHint` avisa a los listeners y cuenta el fallo;
  - `showsCategory` y `offersHint` en los tres modos;
  - la siguiente palabra vuelve a ofrecer la pista;
  - cambiar de idioma no la pierde.
- `hint_button_test`:
  - activo: texto, 48 px de alto y semántica de botón;
  - desactivado: el otro texto, no se hunde y no llama a `onPressed`;
  - guías de a11y en claro y oscuro.
- `game_screen_test`:
  - medio sin categoría y con el botón;
  - al pulsar: la categoría se ve, los fallos bajan en 1, suena el fallo, se
    anuncia y el botón desaparece;
  - con 1 fallo, el botón desactivado con su texto;
  - fácil con la ficha y sin botón; difícil sin ninguno de los dos;
  - con el teclado: Tab, Enter, y la letra siguiente se juega;
  - 393×852 y 852×393 sin scroll y con `expectControlsInside`, con el botón y
    con «Pista: Frutas y verduras»;
  - guías de a11y en claro y oscuro;
  - texto al 200 % sin excepción.
- `difficulty_screen_test`: sigue igual (los textos no cambian).

## Alternativas descartadas
- `BlockButton`: mide 64 px y agrandaría la barra. Añadirle una variante
  pequeña sería una opción para un solo uso.
- Guardar la pista en el ViewModel: forma parte de la partida (cuenta como un
  fallo), así que va en `HangmanGame`, igual que las letras.
- Una clave ARB nueva para el anuncio: se combinan `hint` y `missesLeft`.
