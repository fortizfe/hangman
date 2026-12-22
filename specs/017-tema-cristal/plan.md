# 017 · Tema Cristal — plan

## Estructura (ficheros)

**Nuevos:**

| Fichero | Qué es |
|---|---|
| `lib/ui/core/theme/glass_drawing_palette.dart` | `GlassDrawingPalette extends ThemeExtension`: `cloud`, `line`, `rope`, `face`, `body`, `cheek`; `light` y `dark`. Solo la lleva Cristal. |
| `lib/ui/core/widgets/glass_hangman_painter.dart` | `GlassHangmanPainter extends StagedHangmanPainter`: las 12 piezas de `cristal-dibujo.svg`. |
| `lib/ui/core/widgets/sky_painter.dart` | `SkyPainter`: las tres nubes de la maqueta, ancladas arriba y repartidas según el ancho. |
| `lib/ui/core/widgets/screen_scaffold.dart` | `ScreenScaffold(body)`: `Scaffold` con el cielo detrás si el tema lleva `GlassDrawingPalette`; si no, un `Scaffold` normal. |
| `assets/fonts/Nunito-Variable.ttf`, `assets/fonts/OFL-Nunito.txt` | Nunito variable y su licencia, de `google/fonts` (`ofl/nunito`). |

**Cambian:**
- `app_palette.dart`: `glassLight`, `glassDark` y el getter `solidSurface`
  (`surface` compuesto sobre `background`; igual a `surface` en Bloques y Papel).
- `app_shape.dart`: `pressedScale` (1 en Bloques y Papel) y la constante
  `glass` (contorno 1,5; profundidades 0; radios 14 y 32; escala 0,95).
- `app_theme.dart`: `glassLight()` / `glassDark()` (Nunito, títulos en 900);
  `drawing` pasa a aceptar cualquier `ThemeExtension`.
- `app_theme_style.dart`: `glass`, tercera en `all`.
- `block_pressable.dart`: la pieza pulsada se desplaza `depth` y se escala
  `pressedScale` desde su centro.
- `hangman_drawing.dart`: tercera rama (pintor y descripción).
- Las cinco pantallas: `Scaffold` → `ScreenScaffold`.
- `theme_panel.dart`, `exit_match_dialog.dart` y el icono de la marca ✓/✗ de
  `letter_key.dart`: `solidSurface` en vez de `surface`.
- ARB: `themeGlass` («Cristal»/«Glass») y `hangmanIllustrationGlass`.
- `pubspec.yaml`, `test/flutter_test_config.dart`: Nunito.
- `CLAUDE.md`, `docs/temas-futuros.md`.

## Paleta (roles de `AppPalette`)
Maqueta A salvo lo marcado *derivado* o *ajustado*. Los contrastes son el peor
caso entre cielo y nube, con la transparencia ya compuesta.

| Rol | Claro | Oscuro | Nota |
|---|---|---|---|
| background | `#E6F0FF` | `#0B1424` | maqueta |
| surface | blanco 62 % | `#283854` 55 % | maqueta |
| ink / inkSoft | `#10233F` / `#475A75` | `#EEF4FF` / `#A9B8CE` | ≥ 11,8 / ≥ 5,3 (claro) y ≥ 12,7 / ≥ 7,0 (oscuro) |
| accent, focusRing / onAccent | `#0A62E8` / `#FFFFFF` | `#7DB2FF` / `#06101F` | 5,4 y 8,8 |
| outline | `#5F7391` | `#8797B2` | *derivado*; ≥ 3 con fondo, pieza, tecla fallada y acertada |
| shadow | transparente | transparente | Cristal no tiene sombra sólida |
| hit / onHit | `#CFF2DD` / `#0B5530` | `#174A31` / `#A6F2C9` | maqueta; 7,4 y 7,9 |
| muted (fallada) | tinta 8 % | blanco 4 % | maqueta; el texto es `ink`, no el gris de la maqueta |
| sunflower (opción marcada, medio) | `#FFD166` | `#FFD166` | *derivado* (sol); texto 10,9 |
| mint (fácil) | `#8FDDB3` | `#8FDDB3` | *derivado*; texto 9,9 |
| tomato (difícil, fallos) | `#FF8F82` | `#FF8F82` | *ajustado* desde `#F0604F`; texto 7,1 |
| lilac | `#B9A5F5` | `#B9A5F5` | *derivado* |
| cobalt | `#0A62E8` | `#7DB2FF` | acento |
| onPiece / shine | `#10233F` / `#FFFFFF` | igual | — |
| error / onError | `#B3261E` / `#FFFFFF` | `#FFB4AB` / `#690005` | como Bloques |

`GlassDrawingPalette` (claro / oscuro): nube blanco 85 % / blanco 4 %, trazo
`#10233F` / `#EEF4FF`, cuerda `#E0503F` (*ajustada*: 3,4:1; la maqueta daba 2,8)
/ `#FF8F82`, cara `#FFFFFF` / `#EEF4FF`, cuerpo `#0A62E8` / `#7DB2FF`, mejillas
`#FFB3AE` / `#FF9E97`. En oscuro la cara es clara, así que sus rasgos van
siempre en `#10233F` (en la maqueta quedaban claros sobre claro, invisibles).

## Decisiones
- **Cielo por pantalla**, no detrás del `Navigator`: con `Scaffold`
  transparentes, dos pantallas se verían a la vez durante una transición.
- **`solidSurface` calculado**, no un rol nuevo: es el mismo cristal sobre el cielo.
- **Una sola escala de pulsación** (0,95) para teclas y botones; la maqueta usa
  0,94 y 0,97, y la diferencia no justifica dos valores.
- **Dibujo**: con tres dibujos sigue bastando mirar qué extensión lleva el tema.

- **Texto de cuerpo en 600**: a 400 la etiqueta pequeña de los campos no
  llegaba al contraste al dibujarse en Linux (CI); la maqueta no usa el 400.
- **Foco**: anillo y borde de campo enfocado miden al menos 2 px
  (`AppShape.focusWidth`).

## Rechazado
- `BackdropFilter`: fuera de alcance.
- Un `if (glass)` en los widgets de pieza: la forma sale de `AppShape`.
- Una interfaz de dibujos en el tema: haría que `theme/` dependiera de los pintores.

## ponytail
- Elegir el dibujo por la extensión presente vale para tres; si Constelación
  añade además su propia animación, conviene que cada tema declare su dibujo.
  El comentario `shortcut:` de `HangmanDrawing` se actualiza con ese límite.

## Pruebas (Test-First)
- Contraste: el grupo de la paleta recorre Cristal componiendo la transparencia
  sobre el cielo y sobre la nube; en las paletas opacas no cambia nada.
- `app_shape`, `app_theme`, `app_theme_style`, `glass_drawing_palette`: valores,
  `copyWith`/`lerp`, fuente y tercera opción ES/EN.
- `block_pressable`: con Cristal se encoge y no se desplaza; con movimiento
  reducido no se transforma; Bloques sigue hundiéndose sin escalar.
- `glass_hangman_painter` y `hangman_drawing`: fases, dormido, pintor y descripción.
- `screen_scaffold`: cielo solo con Cristal. Diálogos con fondo opaco.
- `app_test`: elegir Cristal cambia fuente y fondo.
- `allThemes` y `layoutThemes` incluyen Cristal: todas las pantallas pasan la
  matriz sin scroll y las guías de contraste.
