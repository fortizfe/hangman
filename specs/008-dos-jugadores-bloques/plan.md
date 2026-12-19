# 008 · Dos jugadores con el estilo Bloques — plan

## Ficheros

| Fichero | Cambio |
|---|---|
| `lib/ui/core/widgets/block_choice.dart` (nuevo) | `BlockChoice<T>`: `label`, `options` (valor y texto), `selected`, `onSelected`. Fila de fichas (`BlockPressable` + `FilledButton`, alto ≥ 48, radio `radiusControl`). La elegida va en girasol/`onPiece` con `check_rounded`, el resto en `surface`/`ink`. Semántica: contenedor con `label`; cada ficha es botón con `selected` e `inMutuallyExclusiveGroup`. La fila ocupa su ancho natural (`mainAxisSize.min`). |
| `lib/ui/core/widgets/block_panel.dart` (nuevo) | `BlockPanel`: color, radio y `child`, con contorno `outline` de 3 px y sombra sólida `shadow` desplazada `blockDepth`. Lo usan el marcador, el diálogo y el traspaso. |
| `lib/ui/core/widgets/block_button.dart` | `autofocus` (lo pasa al `FilledButton`), para el diálogo. |
| `lib/ui/core/widgets/language_selector.dart` | `BlockChoice<Locale>`. |
| `lib/ui/core/theme/app_theme.dart` | Se borra `segmentedButtonTheme`, que deja de usarse. |
| `lib/ui/two_players/widgets/two_player_setup_screen.dart` | `BlockChoice<int>`. En ventana ancha y baja (ancho ≥ 600 y alto < 500): los nombres en fila, y los puntos y «Empezar» en fila; título `headlineMedium`. |
| `lib/ui/two_players/widgets/exit_match_dialog.dart` | `Dialog` transparente con `BlockPanel` dentro: título, texto, `BlockButton(accent, autofocus)` «Seguir jugando» y `BlockButton.secondary` «Salir». `showDialog` sigue atrapando el foco y devolviéndolo al cerrar. |
| `lib/ui/two_players/widgets/score_card.dart` | Pasa a `BlockPanel`. |
| `lib/ui/two_players/widgets/hand_off_view.dart` | El icono va en un `BlockPanel` lila. |
| `lib/ui/two_players/widgets/match_over_view.dart` | En ventana baja: sin trofeo, título `headlineMedium` y botones en fila. |
| `lib/ui/two_players/widgets/confetti.dart` | Añade cobalto. |

## Teclado del sistema
`CenteredPhase` mantiene su `SingleChildScrollView`, y `Scaffold` reduce el cuerpo cuando se abre el teclado (`resizeToAvoidBottomInset`), así que el campo activo sigue visible con scroll. Se prueba con `viewInsets` de 300 px.

## Tests (test-first)
- `block_choice_test`:
  - marca y semántica de la ficha elegida;
  - tocar una ficha la elige;
  - foco con Tab;
  - guías de a11y en claro y oscuro.
- `block_panel_test`: contorno y sombra.
- Setup:
  - fichas de puntos (5 preseleccionado, ✓);
  - en 393×852 y 852×393 sin scroll, con `expectControlsInside` y las guías en claro y oscuro;
  - con el teclado abierto, el campo 2 es visible;
  - texto al 200 % con scroll y sin excepción.
- Escribir y traspaso: en 393×852 y 852×393 sin scroll; el traspaso no muestra la palabra.
- Partida 2J en 393×852 con 12 letras y marcador: sin scroll.
- Fin del duelo:
  - en 852×393 sin scroll y botones en fila;
  - el confeti está quieto con reducir movimiento (ya existe).
- Diálogo:
  - foco en «Seguir jugando» y vuelta al botón Salir al cerrar;
  - guías de a11y en claro y oscuro.
- Portada y selector de idioma: los finders pasan de `SegmentedButton<Locale>` a `BlockChoice<Locale>`.
- `integration_test/two_players_test.dart` en el simulador.

## Alternativas descartadas
- Restilizar `SegmentedButton`: no se hunde como el resto de piezas (usuario).
- `AlertDialog.adaptive`: en iOS rompe el estilo (usuario).
- Una ficha seleccionable por fichero y widget aparte: la ficha es una función privada de `BlockChoice`, que es su único uso.
