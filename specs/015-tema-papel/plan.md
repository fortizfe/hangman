# 015 · Tema Papel — plan

## Idea
Un tema son tres cosas que hoy están fijas a Bloques: **colores** (ya en
`AppPalette`), **forma de las piezas** (constantes de `AppSpacing`) y
**dibujo** (`BlockHangmanPainter`). El plan saca la forma a un
`ThemeExtension`, añade las paletas y el dibujo de Papel y registra Papel en
`AppThemeStyle.all`. Bloques no cambia de aspecto.

## Estructura (ficheros)

**Nuevos** (una clase por fichero):

| Fichero | Qué es | Por qué existe |
|---|---|---|
| `lib/ui/core/theme/app_shape.dart` | `AppShape extends ThemeExtension`: `outlineWidth`, `pieceDepth` (teclas, fichas, chips, opciones, paneles), `buttonDepth` (botones grandes), `radiusControl`, `radiusButton`. Constantes `blocks` (3, 6, 6, 14, 20, desde `AppSpacing`) y `paper` (2, 3, 5, 12, 20). | La forma de las piezas pasa a depender del tema. |
| `lib/ui/core/theme/paper_drawing_palette.dart` | `PaperDrawingPalette extends ThemeExtension`: colores del dibujo de papel que cambian con el modo (hierba, madera, madera 2, cuerda, cuerpo, piernas, sombra), `light` y `dark`; cara, pelo, mejillas, tinta y brillo de ojos son constantes de la clase. | Los colores del dibujo de Papel no son roles de la interfaz; solo el tema Papel lleva esta extensión. |
| `lib/ui/core/widgets/staged_hangman_painter.dart` | `StagedHangmanPainter extends CustomPainter` (abstracta): `stages`, `designSize`, `stageFor`, `dropDistance`, escala del lienzo, piezas anteriores + pieza nueva con caída/fundido, `shouldRepaint`. Las subclases dan `pieces(canvas)`. | Bloques y Papel revelan igual; así no se duplica. |
| `lib/ui/core/widgets/paper_hangman_painter.dart` | `PaperHangmanPainter extends StagedHangmanPainter`: las 12 piezas de `papel-dibujo.svg`, cada una con su sombra desplazada (3, 4); `mood` elige ojos abiertos o dormidos. | El dibujo de Papel. |
| `assets/fonts/Baloo2-Variable.ttf`, `assets/fonts/OFL-Baloo2.txt` | Baloo 2 variable y su licencia, del repo `google/fonts` (`ofl/baloo2`). | Tipografía de Papel, en el bundle. |
| `specs/015-tema-papel/papel-dibujo.svg` | Geometría de la maqueta. | Referencia del pintor. |

**Cambian:**
- `lib/ui/core/theme/app_palette.dart`: dos roles nuevos, `hit` y `onHit`
  (tecla acertada; en Bloques valen `sunflower` y `onPiece`, así que no cambia
  nada), y las constantes `paperLight` y `paperDark`.
- `lib/ui/core/theme/app_theme.dart`: `_build(palette, brightness, shape,
  fontFamily, {drawing})`; `light()`/`dark()` siguen igual (Bloques, Fredoka) y
  se añaden `paperLight()`/`paperDark()` (Baloo 2, `AppShape.paper`,
  `PaperDrawingPalette`). Títulos de Papel en peso 800, como la maqueta; mismos
  tamaños que Bloques.
- `lib/ui/core/theme/app_theme_style.dart`: `paper` (etiqueta `themePaper`) y
  `all = [blocks, paper]`.
- Widgets que leen la forma: `BlockPressable` (profundidad por parámetro, por
  defecto `pieceDepth`), `BlockPanel`, `BlockButton` (`buttonDepth`),
  `BlockChoice`, `LetterKey` (`hit`/`onHit`), `WordSlots`, `HintChip`,
  `HintButton`, `ExitMatchDialog`, `HandOffView`, `ThemePanel`: de
  `AppSpacing.radius*/outlineWidth/blockDepth` a `AppShape.of(context)`.
  `AppSpacing` conserva los valores de Bloques como fuente de `AppShape.blocks`.
- `lib/ui/core/widgets/block_hangman.dart` → `hangman_drawing.dart`,
  `BlockHangman` → `HangmanDrawing`: elige `PaperHangmanPainter` si el tema
  lleva `PaperDrawingPalette` y `BlockHangmanPainter` si no; `semanticLabel`
  opcional: sin él, describe a su personaje (`hangmanIllustration` o
  `hangmanIllustrationPaper`). Llamadas: portada (los dos layouts) y
  `HangmanRoundView`.
- `lib/ui/core/widgets/block_hangman_painter.dart`: extiende
  `StagedHangmanPainter` (sin cambio visual).
- `pubspec.yaml`: familia `Baloo 2`. `test/flutter_test_config.dart`: carga
  también Baloo 2.
- ARB (es/en): `themePaper` («Papel»/«Paper») y `hangmanIllustrationPaper`.
- `CLAUDE.md` (perfil: temas Bloques y Papel, `AppShape`) y
  `docs/temas-futuros.md` (B pasa a implementado; quedan A y C).

## Paleta Papel (roles de `AppPalette`)
Fuente: maqueta B salvo lo marcado como *derivado* (decisión del usuario:
«los derivo y te los enseño»). Contrastes medidos (WCAG).

| Rol | Claro | Oscuro | Nota |
|---|---|---|---|
| background | `#E4F2EA` | `#17221F` | maqueta |
| surface (teclas, fichas, paneles) | `#FFFFFF` | `#2B3B37` | maqueta (`--key`) |
| ink / inkSoft | `#233130` / `#4C5F5C` | `#F1F7F4` / `#B5C6C1` | maqueta; ink/fondo 11,7 y 15,1 |
| accent / onAccent | `#C8432E` / `#FFFFFF` | `#FF8A73` / `#2A0E07` | maqueta; 4,9 y 7,9 |
| outline (contorno 2 px) | `#4C5F5C` | `#7F948E` | *derivado*; con el fondo 5,9 y 5,1; con la pieza 6,8 y 3,7 |
| shadow | `rgba(35,49,48,.16)` | `rgba(0,0,0,.45)` | maqueta |
| hit / onHit | `#23786A` / `#FFFFFF` | `#5CC7AE` / `#0B2420` | maqueta; 5,3 y 8,0 |
| muted (tecla fallada) | `#CFE2D7` | `#1E2B28` | maqueta; el texto es `ink` (10,0 y 13,5), más legible que `--missInk` |
| sunflower (opción marcada, piezas) | `#F4B63F` | `#F4B63F` | *derivado* (mostaza de la cuerda); onPiece encima 7,5 |
| mint | `#8CCB9E` | `#5CC7AE` | *derivado* (hierba / madera); onPiece encima ≥ 6,6 |
| tomato | `#F0705A` | `#FF8A73` | *derivado*; lleva texto (dificultad difícil), así que más claro que el cuerpo del dibujo `#E8553E`: onPiece encima 4,6 y 5,9 |
| lilac | `#F59A8B` | `#F59A8B` | *derivado* (mejillas); nunca lleva texto |
| cobalt | `#2E4A5C` | `#9FC3D6` | *derivado* (piernas); nunca lleva texto |
| shine | `#FFFFFF` | `#FFFFFF` | — |
| onPiece | `#233130` | `#233130` | *derivado* (`--fink`) |
| focusRing | `#C8432E` | `#FF8A73` | maqueta (`focus-visible`) |
| error / onError | `#B3261E` / `#FFFFFF` | `#FFB4AB` / `#690005` | *derivado*, como Bloques |

`PaperDrawingPalette` (maqueta, claro / oscuro): hierba `#8CCB9E`/`#3B7A5E`,
madera `#2F8F7A`/`#5CC7AE`, madera 2 `#226B5B`/`#3E9C86`, cuerda
`#E2A22E`/`#F4B63F`, cara `#FFD7B8`, pelo `#6B3E2E`, cuerpo `#E8553E`/`#FF8A73`,
piernas `#2E4A5C`/`#9FC3D6`, mejillas `#F59A8B`, tinta
`#233130`, sombra `rgba(35,49,48,.16)`/`rgba(0,0,0,.4)`.

## Decisiones
- **Forma en `ThemeExtension`**: es lo que el SDK ofrece para valores propios
  del tema; los widgets leen `AppShape.of(context)` (un `static` de una línea
  sobre `Theme.of(context).extension`). Layout (espaciados, breakpoints,
  alturas) sigue en `AppSpacing`, igual para todos los temas.
- **Dos profundidades**: Papel distingue tecla (3 px) y botón (5 px); en
  Bloques las dos valen 6, así que no cambia.
- **Contorno**: decisión del usuario; mismo mecanismo que Bloques (el grosor
  viene de `AppShape.outlineWidth`, el color de `palette.outline`).
- **Tecla acertada**: roles `hit`/`onHit` en vez de reutilizar `sunflower`,
  que en Papel es la opción marcada; las marcas ✓/✗ se quedan.
- **Qué dibujo**: la presencia de `PaperDrawingPalette` en el tema elige el
  pintor. Sin enum ni registro.
- **Fuente**: `_build` recibe la familia; el eje de peso variable se sigue
  fijando como con Fredoka.
- **Sin cambios en `web/`**: el `theme-color` y su test siguen con Bloques.

## Rechazado
- Un `ThemeExtension` con un pintor dentro (función en el tema): más
  ceremonia (`copyWith`/`lerp` de una función) para dos dibujos.
- Duplicar la lógica de fases y caída en el pintor de Papel: ~40 líneas
  repetidas; la clase base las comparte.
- Seguir con las constantes de `AppSpacing` y un `if (paper)` en cada widget.
- Contorno como en la maqueta (sin él): no cumple 3:1 (decisión del usuario).
- Fondo de colinas en las pantallas: fuera de alcance (decisión del usuario).

## ponytail
- **Elección de dibujo por la extensión**: el límite es un tercer tema con su
  propio dibujo; entonces el dibujo pasa a ser un campo del tema
  (`AppShape` o una extensión `HangmanArt`). Comentario `shortcut:` en
  `HangmanDrawing`.
- Un solo radio de control (12) para teclas, fichas y chips en Papel, aunque la
  maqueta use 10 en las fichas de la palabra: la diferencia no se ve a 48 px.

## Pruebas (Test-First)
- `test/helpers/themes.dart`: `allThemes` = Bloques y Papel × claro y oscuro,
  con nombre; los tests de pantalla que hoy recorren `light`/`dark` lo usan
  (portada, partida 1J y 2J, configuración, dificultad, marcador, panel de tema).
- `app_palette_contrast_test`: los pares de texto ≥ 4,5 y contorno/fondo,
  contorno/pieza y `focusRing`/fondo ≥ 3 en las cuatro paletas.
- `app_theme_test`: Papel lleva su paleta, `AppShape.paper`, Baloo 2 y
  `PaperDrawingPalette`; Bloques sigue con lo de hoy y sin la extensión.
- `app_shape_test`: valores de `blocks` (iguales a `AppSpacing`) y `paper`;
  `lerp`/`copyWith`.
- `app_theme_style_test`: `all = [blocks, paper]`, «Papel»/«Paper».
- `paper_hangman_painter_test`: fases 0-12 (qué piezas pinta), dormido frente a
  sonriente, escala al tamaño disponible.
- `hangman_drawing_test` (el actual `block_hangman_test`): elige el pintor según
  el tema; la descripción por defecto según el personaje; caída y fundido
  siguen igual.
- Tests de piezas (`block_pressable`, `block_panel`, `block_button`,
  `letter_key`, `word_slots`, `block_choice`): profundidad, radio y contorno
  salen del tema (un caso con Papel); la tecla acertada usa `hit`/`onHit`.
- `theme_panel_test`: Papel aparece y se puede elegir.
- `app_test`: elegir Papel cambia la fuente y el fondo de la portada.
- Matriz `supportedDevices` + `belowRange` con Papel claro y oscuro en todas las
  pantallas (Baloo 2 mide distinto que Fredoka: si algo no cabe, se ajusta solo
  el `height` del texto en el tema Papel, no el layout).
