# 013 · Resto de pantallas sin scroll — plan

## Ficheros

| Fichero | Cambio |
|---|---|
| `lib/ui/core/widgets/window_height.dart` (nuevo) | `bool isTightWindow(BuildContext context)`: alto útil (`MediaQuery.sizeOf(context).height − MediaQuery.paddingOf(context).vertical`) < `AppSpacing.tallHeight`. Se llama fuera del `SafeArea` (las pantallas y `CenteredPhase` lo están). Es la misma regla que usa `GameCompactLayout` con sus `constraints`. |
| `lib/ui/two_players/widgets/centered_phase.dart` | Relleno de `AppSpacing.s` en lugar de `m` si `isTightWindow`. Sirve para la configuración, escribir, el turno y el fin de partida. |
| `lib/ui/two_players/widgets/two_player_setup_screen.dart` | Con `isTightWindow` y sin `wide`: título `headlineMedium` (como en `wide`); huecos de `m` tras el título y antes de «Empezar» (hoy `xl`). `wide` (horizontal) no cambia. |
| `lib/ui/two_players/widgets/hand_off_view.dart` | `short` (alto < `shortHeight`): sin el panel del icono ⇄ (`ExcludeSemantics`, decorativo) y hueco `m` antes del botón (hoy `xl`). |
| `lib/ui/two_players/widgets/match_over_view.dart` | Sin cambios. Al implementar se vio que con los márgenes de 8 px de `CenteredPhase` ya cabe en todo el rango, así que conserva las tarjetas del marcador (más vistosas en la celebración). |
| `lib/ui/two_players/widgets/exit_match_dialog.dart` | `short`: los dos botones en una `Row` (`Expanded`), como en `MatchOverView`. |
| `lib/ui/home/widgets/home_expanded_layout.dart` | `short`: `gap` de `s` en lugar de `m`. |
| `CLAUDE.md` | En el perfil: el rango sin scroll (vertical ≥ 360×540, horizontal ≥ 640×320, tablets; texto al 100 %), los umbrales (`tallHeight`, `shortHeight`) y el helper `test/helpers/devices.dart`. |

## Decisiones de diseño
- **Una sola regla de «pantalla baja» para todo**: `isTightWindow` reproduce
  el `tight` del layout compacto de la partida. Se descarta
  `MediaQuery.sizeOf(context).height < tallHeight` a secas, porque cambiaría
  el significado del token según quién lo use.
- **`GameCompactLayout` no se cambia**: dentro del `SafeArea` usa
  `constraints.maxHeight`, que es el mismo alto útil. Pasarlo a
  `isTightWindow` no funcionaría ahí, porque el `SafeArea` quita el `padding`
  del `MediaQuery`.
- **`short` (horizontal) sigue siendo `height < shortHeight`**: es como ya
  lo calculan `MatchOverView`, `HomeExpandedLayout` y la configuración.
- **Concesiones**: el icono ⇄ y el trofeo son decoración, sin información, y
  se ocultan en horizontal bajo. Los textos y los botones no cambian.

## Accesibilidad
- Botones ≥ 48 px. En una `Row`, los botones del diálogo mantienen el ancho
  completo de su mitad, como «Revancha» y «Menú».
- `Semantics`: sin cambios. El icono ⇄ ya estaba excluido, y el marcador en
  una fila se lee igual.
- El foco del diálogo sigue en «Seguir jugando» (`autofocus`).
- Texto al 200 %: `CenteredPhase` y el diálogo siguen con su scroll como red
  de seguridad. La configuración vuelve a la columna apilada en horizontal
  (regla de `wide` actual).

## Tests (test-first)
- `two_player_setup_screen_test`: la matriz `supportedDevices` sin scroll y
  con los controles dentro del `SafeArea`. A 360×540, los tres puntos en una
  fila. `belowRange` sin desbordamiento.
- `two_player_screen_test`, en la matriz `supportedDevices`:
  - escribir, turno y fin de partida sin scroll y con los controles dentro;
  - diálogo de salir sin scroll y con los dos botones visibles;
  - en horizontal bajo, el turno sin icono y los botones del diálogo en una
    fila;
  - a 360×540, el fin de partida con el marcador en una fila;
  - a 393×852, el icono, el trofeo y los botones apilados del diálogo, como
    hoy.
- `home_screen_test`: la matriz sin scroll (hoy solo el iPhone 16).
- `difficulty_screen_test`: la matriz sin scroll, como vigilancia (ya
  cumple).
- `window_height_test` (nuevo): el iPhone 16 (852 − 93 = 759) no es bajo; el
  mini (812 − 84 = 728) y 393×659 sí.
- `meetsGuideline` en claro y oscuro a 360×540 y 640×320 en la configuración,
  el turno y el diálogo.

## Alternativas descartadas
- **`CenteredPhase` decide por `LayoutBuilder` y pasa `tight` a sus hijos
  con un builder**: cambiaría la API de cuatro pantallas, cuando el helper ya
  da el mismo dato.
- **Ocultar el contador «0/12» de los nombres**: informa del límite. No hace
  falta (medido).
- **Puntos y «Empezar» en una fila en vertical**: a 360 px no caben. Con el
  título y los huecos basta.
