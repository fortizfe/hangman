# 021 · Tema Píxel — spec

HU: [`.hu/006-temas-nuevos/HU-02-tema-pixel.md`](../../.hu/006-temas-nuevos/HU-02-tema-pixel.md) · Jira: [HANGMAN-29](https://fortizfe.atlassian.net/browse/HANGMAN-29)

## Estado actual (verificado en el código)
- Las piezas se pintan con `BoxDecoration` y `RoundedRectangleBorder`: solo radios, sin muescas.
- `BlockPressable` baja la pieza siempre en 120 ms (`MotionTokens.press`).
- `PieceArrival` tiene `drop`, `lightUp` y `draw`; con movimiento reducido, `draw` aparece de golpe.
- `AppTheme._build` fija tamaños y pesos de letra para todos los temas.

## Qué cambia para el usuario
- **Píxel** («Pixel») es la sexta opción de la lista, con su tecla de muestra.
- En claro, día amarillo con colinas, nubes y sol; en oscuro, noche ciruela con luna y estrellas. Todo fijo.
- Teclas y botones de esquinas escalonadas, contorno de 3 px y canto inferior; Jersey 10.
- Al pulsar, la pieza baja en seco sobre su canto; con movimiento reducido se atenúa.
- Cada fallo baja su pieza en 4 saltos (240 ms); con movimiento reducido aparece de golpe.
- El personaje es un robot que al perder se duerme.
- Los demás temas, sin cambios.

## Textos (validados por el usuario, 2026-12-22)
- Nombre: «Píxel» / «Pixel».
- Dibujo: «Un robot sonriente hecho de píxeles, junto a una horca de bloques» / «A smiling pixel robot, next to a gallows made of blocks».

## Fuera de alcance
El de la HU: escenario animado, sonidos de 8 bits, persistencia y colores de `web/`.
