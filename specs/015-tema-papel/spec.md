# 015 · Tema Papel — spec

HU: [`.hu/005-temas/HU-02-tema-papel.md`](../../.hu/005-temas/HU-02-tema-papel.md) · Jira: [HANGMAN-19](https://fortizfe.atlassian.net/browse/HANGMAN-19) · Epic: [HANGMAN-21](https://fortizfe.atlassian.net/browse/HANGMAN-21)

## Estado actual (verificado en el código)
- `AppThemeStyle.all = [blocks]` (`lib/ui/core/theme/app_theme_style.dart`); el
  panel de tema ya pinta cualquier estilo de esa lista con su tecla de muestra.
- Las medidas de pieza son constantes de Bloques en `AppSpacing`
  (`radiusControl` 14, `radiusButton` 20, `outlineWidth` 3, `blockDepth` 6) y
  las leen directamente `BlockPressable`, `BlockPanel`, `BlockButton`,
  `BlockChoice`, `LetterKey`, `WordSlots`, `HintChip`, `HintButton`,
  `ExitMatchDialog`, `HandOffView`, `ThemePanel` y `AppTheme`.
- Los colores salen de `AppPalette` (19 roles); la tecla acertada usa
  `sunflower` + `onPiece`.
- `AppTheme` construye solo Bloques, con Fredoka (variable).
- El dibujo es `BlockHangman` + `BlockHangmanPainter` (lienzo 200×240, 12
  fases, pieza nueva que cae con muelle o aparece con fundido). La portada le
  pasa `hangmanIllustration` («Un monstruito lila…»).
- Los tests cargan Fredoka en `test/flutter_test_config.dart` para medir el
  texto como en la app.

## Qué cambia para el usuario
- En el panel de tema aparece **Papel** («Paper» en inglés), con su tecla de
  muestra. Al elegirlo, toda la app cambia al instante; Bloques se ve igual que
  hoy.
- **Papel claro y oscuro** con la paleta de la maqueta B (tabla en `plan.md`) y
  la tipografía **Baloo 2**.
- **Piezas de cartulina**: teclas, fichas y chips con radio 12 y sombra de
  3 px; botones grandes con radio 20 y sombra de 5 px. Todas con un **contorno
  fino de 2 px** (≥ 3:1 con el fondo) que no está en la maqueta, y se hunden al
  pulsarlas (con movimiento reducido, se atenúan como en Bloques).
- **Tecla acertada verde** (#23786A, texto blanco; en oscuro #5CC7AE) con su ✓;
  la fallada, gris menta tachada con su ✗.
- **Dibujo de papel**: tiras verde azulado sobre un montículo de hierba, cuerda
  mostaza y un niño con pelo castaño, bufanda mostaza, cuerpo teja y piernas
  azul tinta; cada pieza con su sombra de papel. Al perder, el niño cierra los
  ojos (dormido). Misma animación de pieza nueva que en Bloques.
- **Lector de pantalla** en la portada: «Un niño sonriente con bufanda mostaza,
  junto a una horca de tiras de papel sobre la hierba» / «A smiling child with a
  mustard scarf, next to a gallows made of paper strips on the grass».
- Fondo de pantalla menta liso: las colinas solo existen dentro del dibujo.

## Fuera de alcance
- `web/` (theme-color, manifest, iconos): sigue con Bloques.
- Recordar el tema entre visitas.
- Colinas y sol de fondo en las pantallas, y cualquier animación de papel extra.
- Temas Cristal y Constelación.
