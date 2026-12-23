# 027 · Tema Circo — spec

HU: [`.hu/007-temas-de-aventura/HU-04-tema-circo.md`](../../.hu/007-temas-de-aventura/HU-04-tema-circo.md) · Jira: [HANGMAN-37](https://fortizfe.atlassian.net/browse/HANGMAN-37)

## Estado actual (verificado en el código)
- Hay ocho temas. `AppShape` ya achata una pieza al pulsarla (`pressedScale` y `pressedScaleX`, Plastilina) y ya admite botones píldora (Arrecife).
- La forma de una tecla sale de `AppShape.border` y es la misma acertada, fallada o sin probar.
- `StagedHangmanPainter.pivoted` transforma la pieza nueva alrededor de un punto y `newPieceOpacity` la funde. Polo Norte usa los dos a la vez.
- Los fondos se pintan en toda la pantalla, sin saber dónde empieza la zona segura.

## Qué cambia para el usuario
- **Circo** («Circus») es la novena opción de la lista, con su tecla de muestra.
- Bajo la carpa: crema de día y granate de noche, con un toldo de rayas arriba y una fila de bombillas abajo, fijos y detrás de cada pantalla. En un móvil con muesca, el toldo cuelga por debajo de ella.
- Botones píldora y teclas de esquinas redondeadas con canto. La tecla acertada queda picada como una entrada: una muesca a cada lado. Letra Lilita One.
- Al pulsar, la pieza se achata como un tambor; con movimiento reducido se atenúa.
- Un elefante cuelga de un poste de carpa a rayas con banderín. Cada pieza nueva se infla como un globo mientras aparece. Con movimiento reducido está ahí de golpe. Al perder, el elefante se duerme.
- Los demás temas, sin cambios.

## Textos (validados por el usuario, 2026-12-23)
- Nombre: «Circo» / «Circus».
- Dibujo: «Un elefante sonriente colgado de un poste de carpa» / «A smiling elephant hanging from a circus tent pole».

## Fuera de alcance
El de la HU: fondo animado, sonidos, persistencia y colores de `web/`.
