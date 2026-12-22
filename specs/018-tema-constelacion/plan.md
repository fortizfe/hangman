# 018 · Tema Constelación — plan

## Estructura (ficheros)

**Nuevos:**

| Fichero | Qué es |
|---|---|
| `lib/ui/core/widgets/hangman_art.dart` | `HangmanArt`: lo que un tema decide de su dibujo, junto: descripción, pintor y si la pieza nueva se enciende en vez de caer. `HangmanArt.of(theme)` lo elige una sola vez. |
| `lib/ui/core/theme/constellation_drawing_palette.dart` | `ConstellationDrawingPalette extends ThemeExtension`: `sky` (estrellas de fondo), `line`, `star`, `glow`, `face`; `light` y `dark`. |
| `lib/ui/core/widgets/constellation_hangman_painter.dart` | `ConstellationHangmanPainter extends StagedHangmanPainter`: las 12 fases. |
| `lib/ui/core/widgets/stars_painter.dart` | `StarsPainter`: las 28 estrellas de la portada de la maqueta, repartidas por ancho y alto. |
| `assets/fonts/Lexend-Variable.ttf`, `assets/fonts/OFL-Lexend.txt` | Lexend variable (176 KB) y su licencia (4 KB), de `google/fonts` (`ofl/lexend`). |

**Cambian:**
- `hangman_drawing.dart`: usa `HangmanArt`; desaparecen los ternarios y el comentario `shortcut:`.
- `screen_scaffold.dart`: pintor de fondo según el tema, con el mismo árbol en todos.
- `theme_panel.dart`: compacto en ventanas bajas (ver abajo).
- `app_palette.dart`: `constellationLight`, `constellationDark`.
- `app_shape.dart`: `constellation` (como `glass`, con radio 12).
- `app_theme.dart`: `constellationLight()` / `constellationDark()` (Lexend, títulos en 600).
- `app_theme_style.dart`: `constellation`, cuarta en `all`.
- ARB: `themeConstellation` y `hangmanIllustrationConstellation`.
- `pubspec.yaml`, `test/flutter_test_config.dart`: Lexend.
- `CLAUDE.md`, `docs/temas-futuros.md`.

## Paleta (roles de `AppPalette`)
Maqueta C salvo lo marcado *derivado* o *ajustado*. Contrastes calculados.

| Rol | Claro | Oscuro | Nota |
|---|---|---|---|
| background | `#F1EEFF` | `#0E1033` | maqueta |
| surface | `#FFFFFF` | blanco 7 % | maqueta |
| ink / inkSoft | `#1E1B4B` / `#4F4A80` | `#F3F1FF` / `#B9B6E0` | maqueta |
| accent, focusRing / onAccent | `#4B3FD1` / `#FFFFFF` | `#FFD66B` / `#241A00` | 7,2 y 12,3 |
| outline | `#6F69A6` | `#7370A8` | *derivado*; ≥ 3 con fondo, pieza, tecla fallada y acertada (la línea de la maqueta es casi invisible) |
| shadow | transparente | transparente | sin sombra sólida |
| hit / onHit | `#FFE9A8` / `#4A3600` | `#FFD66B` / `#241A00` | maqueta; 9,6 y 12,3 |
| muted (fallada) | `#E3DFF7` | blanco 3 % | maqueta; el texto es `ink`, no el gris de la maqueta |
| sunflower | `#FFD66B` | igual | oro de la maqueta; texto 11,5 |
| mint | `#9ADBC0` | igual | *derivado*; texto 10,1 |
| tomato | `#FF9C94` | igual | *derivado* (coral); texto 7,9 |
| lilac | `#B9B6FF` | igual | línea de la maqueta |
| cobalt | `#4B3FD1` | `#B9B6FF` | no lleva texto |
| onPiece / shine | `#1E1B4B` / `#FFFFFF` | igual | — |
| error / onError | `#B3261E` / `#FFFFFF` | `#FFB4AB` / `#690005` | como Bloques |

`ConstellationDrawingPalette` (claro / oscuro):
- `sky`: `#4B3FD1` al 14 % / blanco al 20 %. *Ajustado*: con el 18 % y el 35 %
  de la maqueta, un texto sobre una estrella bajaba a 4,35 y 3,0.
- `line`: `#6C63D9` (4,2) / `#B9B6FF` (9,8), maqueta.
- `star`: `#A87200` (3,6; *ajustada*, la maqueta daba 2,6) / `#FFE7A3` (15,1).
- `glow` (halo, decorativo): `rgba(255,196,0,.28)` / `rgba(255,214,107,.3)`.
- `face`: `rgba(108,99,217,.08)` / blanco 6 %.

## Dibujo (lienzo 200 × 240)
Línea de 2,5 px con extremos redondos. Una estrella de escala *s* es un halo de
radio 2,2 × 3*s* y un punto de radio 3*s*.

1. Base: (26,222)–(154,222); estrellas en los extremos y en (50,222) a 0,8.
2. Poste: (50,222)–(50,28); estrellas en (50,125) a 0,8 y (50,28).
3. Travesaño: (50,28)–(138,28); estrella en (138,28).
4. Refuerzo: (50,70)–(92,28); estrellas de radio 2 en los extremos.
5. Cuerda: (138,28)–(138,58) discontinua 3/5; estrella en (138,60) a 0,8.
6. Cabeza: anillo de radio 22 en (138,84); estrellas de radio 2 en (118,76) y (158,76).
7. Cara: sonrisa (132,93)→(144,93) y ojos de radio 2,8 en (130,83) y (146,83); dormido, dos curvas (126,83)→(134,83) y (142,83)→(150,83).
8. Cuerpo: (138,106)–(138,152); estrellas en (138,128) de radio 2,2 y (138,152).
9-10. Brazos: (138,116)–(112,136) y (138,116)–(164,136), con estrella en la mano.
11-12. Piernas: (138,152)–(120,198) y (138,152)–(156,198), con estrella en el pie.

## Panel «Tema» en ventanas bajas
Con `isTightWindow`: margen exterior 8, separación entre bloques 8 y relleno 16.
En horizontal bajo (`short`): relleno 8 y ancho máximo 640 en vez de 560. El
resto de ventanas no cambia. Medido con un cuarto estilo de prueba, con letra más
ancha y con cada estilo elegido, en ES y EN: sin scroll en los móviles
soportados. No hace falta fijar la rejilla de 2×2: los estilos se reparten solos
en 2 o 3 filas. Se repite la medida con Lexend real.

## Decisiones
- **`HangmanArt` en `widgets/`**, no en el tema: `theme/` sigue sin depender de los pintores.
- **Fundido**: el mismo camino que ya usa el movimiento reducido (`MotionTokens.fade`, 200 ms); la maqueta usa 350, y otro token no se justifica.
- **Teclas translúcidas en oscuro**: los diálogos ya usan `solidSurface`.

## Rechazado
- Generalizar `SkyPainter` a nubes y estrellas: son dos dibujos distintos sin código común.
- Quitar la tecla de muestra en ventanas bajas: el usuario prefirió conservarla.

## Pruebas (Test-First)
- `hangman_art` / `hangman_drawing`: cada tema da su pintor y su descripción; con Constelación un fallo funde sin desplazar, y los otros tres siguen cayendo.
- Contraste: la paleta se mide sobre el fondo y sobre una estrella; línea y estrella del dibujo ≥ 3:1.
- `constellation_hangman_painter`, `stars_painter`, `screen_scaffold`: fases, dormido, estrellas dentro del lienzo y fondo solo con su tema.
- `theme_panel`: sin scroll en `supportedDevices` × estilo elegido × idioma.
- `app_test`: elegir Constelación cambia fuente y fondo, y el foco vuelve a «Tema».
- `allThemes` y `layoutThemes` incluyen Constelación.
