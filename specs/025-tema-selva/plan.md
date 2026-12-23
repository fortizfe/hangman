# 025 · Tema Selva — plan

## Estructura (ficheros)

**Nuevos:**

| Fichero | Qué es |
|---|---|
| `lib/ui/core/theme/jungle_drawing_palette.dart` | `JungleDrawingPalette extends ThemeExtension`: línea, corteza, hoja, piel y hoja del fondo por modo (`light`, `dark`); cara, constante. |
| `lib/ui/core/widgets/jungle_hangman_painter.dart` | `JungleHangmanPainter extends StagedHangmanPainter`: las 12 fases. |
| `lib/ui/core/widgets/jungle_scenery_painter.dart` | `JungleSceneryPainter`: las seis hojas del fondo. |
| `assets/fonts/Chewy-Regular.ttf`, `LICENSE-Chewy.txt` | Letra (41 KB) y licencia Apache 2.0, de `google/fonts` (`apache/chewy`). |

**Cambian:**
- `app_shape.dart`: constante `jungle`, sin campos nuevos.
- `app_theme.dart`: `jungleLight()`, `jungleDark()`. `app_palette.dart`: `jungleLight`, `jungleDark`.
- `staged_hangman_painter.dart`, `comic_hangman_painter.dart`: `_burst` sube a la base para que lo usen los dos.
- `piece_arrival.dart`, `hangman_drawing.dart`, `hangman_art.dart`: `PieceArrival.swing`. `motion_tokens.dart`: `swing`.
- `app_theme_style.dart` (`jungle`, séptima), `screen_scaffold.dart`.
- ARB: `themeJungle`, `hangmanIllustrationJungle`.
- `pubspec.yaml`, `test/flutter_test_config.dart`, `test/helpers/themes.dart`, `CLAUDE.md`.

## Forma y pulsación
- Contorno 2; `pieceDepth` y `buttonDepth` 4; `radiusControl` 22/6/22/6; `radiusButton` 30/8/30/8 (desde arriba a la izquierda, como en CSS).
- `pressedTilt` −3°; la pieza baja su canto, como en los demás temas con canto.
- Si a 200 % una letra asoma por la esquina amplia de una tecla de 48 px, se limita con `maxKeyTextScale`, que ya existe.

## Letra
Chewy tiene un solo peso: 400 en todo (`titleWeight` y `uiWeight`). Cubre todos los caracteres de los ARB y de `assets/words/` (comprobado).

## Paleta (roles de `AppPalette`)
Maqueta salvo lo marcado. Contrastes calculados contra fondo, hoja, pieza y tecla fallada.

| Rol | Claro | Oscuro | Nota |
|---|---|---|---|
| background | `#E4F3CF` | `#0E2418` | maqueta |
| surface | `#FBFFF2` | `#1E4230` | maqueta |
| ink | `#17331C` | `#F0FBE6` | maqueta |
| inkSoft | `#38573A` | `#B9D9B5` | maqueta; ≥ 5,6 |
| accent / onAccent | `#1F6B33` / `#FFFFFF` | `#FFC53D` / `#2B1D00` | maqueta; ≥ 4,6 sobre la hoja |
| focusRing | `#1D4ED8` | `#FFC53D` | claro *ajustado*: el verde del acento no se distinguía del contorno |
| outline, shadow | `#3F7040` | `#7FB286` | maqueta; ≥ 4 |
| hit / onHit | `#FFC53D` / `#2E2000` | `#9BE15D` / `#14300A` | maqueta |
| muted | `#C9E0AC` | `#0A1B12` | maqueta |
| tomato / sunflower / mint / lilac | `#FF8A70` / `#FFC53D` / `#6FD08C` / `#C9B0FF` | igual | *derivado*; texto ≥ 5,9 |
| cobalt | `#1D4ED8` | `#6FA8FF` | *derivado*; confeti |
| shine / onPiece | `#FFFFFF` / `#17331C` | igual | *derivado* |
| error / onError | `#A31515` / `#FFFFFF` | `#FFD6D0` / `#690005` | *derivado*, los de Cómic; ≥ 5,5 |

`JungleDrawingPalette`:

| Color | Claro | Oscuro | Nota |
|---|---|---|---|
| line | `#17331C` | `#DDF5D0` | *ajustado*: el contorno de la maqueta daba 1,0–1,5 con la corteza |
| bark | `#A87040` | `#9A6538` | *ajustado* para dar ≥ 3 con la línea |
| leaf | `#2F8F46` | `#2F8F46` | oscuro *ajustado*, igual motivo |
| skin | `#E7B98A` | `#EBC193` | maqueta |
| backdrop | `#C3E1B6` | `#1E482C` | *ajustado*: hoja del fondo, opaca y más suave (18 % y 25 %) |

## Dibujo y fondo
- Geometría de `disenos/selva/dibujo-*.svg`. La liana y la cola llevan también línea: en la maqueta no tenían.
- Las hojas de la rama van con la viga (fase 3) y con el tirante (fase 4); la cola, con el cuerpo (fase 8); manos y pies, con cada brazo y pierna.
- Cara dormida: dos párpados cerrados y la misma sonrisa.
- `swing`: la pieza nueva empieza girada −14° sobre su borde superior (los brazos y las piernas, sobre el hombro y la cadera) y la lleva a su sitio un muelle. Viaja por el argumento `drawn` del pintor.
- `MotionTokens.swing`: 600 ms y rebote 0,6. `blockSnap` solo se pasa unos 0,6° y no se vería el balanceo; este se pasa unos 3°.
- Fondo: las seis hojas de la maqueta, opacas, en el mismo sitio relativo y a escala de la pantalla.

## Decisiones
- **Línea del dibujo verde muy oscuro en claro** — usuario (2026-12-23).
- **Foco azul en claro** — usuario (2026-12-23).
- **Cada pieza cuelga y se mece** — usuario (2026-12-23).
- **Con movimiento reducido, de golpe** — HU.

## Rechazado
- Hojas translúcidas: donde se cruzan dos, el contorno baja de 3:1.
- Copiar `_burst` en el pintor nuevo: es la misma transformación.

## Pruebas (Test-First)
- `app_shape`, `jungle_theme`: forma, letra, peso, paleta y dibujo.
- Contraste: paleta sobre la hoja del fondo; línea ≥ 3:1 con fondo, hoja del fondo, corteza y hoja.
- `jungle_hangman_painter`: 12 fases, dormido, pieza a medio balanceo.
- `hangman_drawing`: se mece y se asienta; con movimiento reducido, de golpe; descripción ES/EN.
- `jungle_scenery_painter`, `screen_scaffold`: las hojas solo con su tema.
- `app_test`, `allThemes`, `layoutThemes` y `withoutScenery`.
