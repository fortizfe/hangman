# 023 · Tema Arrecife — spec

HU: [`.hu/006-temas-nuevos/HU-04-tema-arrecife.md`](../../.hu/006-temas-nuevos/HU-04-tema-arrecife.md) · Jira: [HANGMAN-31](https://fortizfe.atlassian.net/browse/HANGMAN-31)

## Estado actual (verificado en el código)
- Hay siete temas; `AppShape` ya permite teclas redondas, botones píldora, piezas sin canto y pulsación que encoge.
- Ninguna `PieceArrival` sube: `drop`, `hop` y `plop` bajan, `lightUp` funde en el sitio y `draw` traza.

## Qué cambia para el usuario
- **Arrecife** («Reef») es la octava opción de la lista, con su tecla de muestra.
- Laguna turquesa con rayos de luz en claro; abismo con puntos de luz en oscuro. Peces, algas y burbujas fijos.
- Teclas redondas, botones píldora, contorno fino, sin canto. Letra Quicksand.
- Al pulsar, la pieza se encoge al 92 %; con movimiento reducido se atenúa.
- Cada fallo hace subir flotando su pieza mientras aparece; con movimiento reducido está ahí de golpe.
- El personaje es un buzo que cuelga de su manguera de aire y al perder se duerme.
- Los demás temas, sin cambios.

## Textos (validados por el usuario, 2026-12-23)
- Nombre: «Arrecife» / «Reef».
- Dibujo: «Un buzo sonriente colgado de su manguera de aire, junto a una horca de coral» / «A smiling diver hanging from their air hose, next to a coral gallows».

## Fuera de alcance
El de la HU: escenario animado, persistencia y colores de `web/`. Además, la media luna de luz de las teclas (usuario, 2026-12-23): si las teclas se ven planas en oscuro.
