# 017 · Tema Cristal — spec

HU: [`.hu/005-temas/HU-04-tema-cristal.md`](../../.hu/005-temas/HU-04-tema-cristal.md) · Jira: [HANGMAN-23](https://fortizfe.atlassian.net/browse/HANGMAN-23)

## Estado actual (verificado en el código)
- `AppThemeStyle.all = [blocks, paper]`; el panel pinta cualquier estilo de la lista.
- Un tema es `AppPalette` + `AppShape` + fuente + dibujo opcional (`PaperDrawingPalette`).
- `BlockPressable` siempre desplaza la pieza sobre su sombra; no sabe encogerla.
- `HangmanDrawing` elige entre dos dibujos por la presencia de `PaperDrawingPalette`.
- Las cinco pantallas usan un `Scaffold` con fondo liso; no hay fondo decorado.
- Los dos diálogos pintan su `BlockPanel` con `palette.surface`.

## Qué cambia para el usuario
- **Cristal** («Glass» en inglés) es la tercera opción del panel, con su tecla de muestra.
- Fondo de cielo con nubes fijas en todas las pantallas; en oscuro, muy tenues.
- Teclas, fichas y botones secundarios translúcidos con contorno fino de 1,5 px,
  sin sombra; radio 14 y botones píldora. Tipografía Nunito.
- Al pulsar, la pieza se encoge al 95 %; con movimiento reducido se atenúa.
- Dibujo de trazo redondeado, cuerda coral y personaje de cuerpo azul que al perder se duerme.
- Diálogos opacos. Bloques y Papel, sin cambios.

## Fuera de alcance
El de la HU: blur real, nubes animadas, persistencia, colores de `web/` y Constelación.
