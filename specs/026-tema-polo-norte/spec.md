# 026 · Tema Polo Norte — spec

HU: [`.hu/007-temas-de-aventura/HU-03-tema-polo-norte.md`](../../.hu/007-temas-de-aventura/HU-03-tema-polo-norte.md) · Jira: [HANGMAN-36](https://fortizfe.atlassian.net/browse/HANGMAN-36)

## Estado actual (verificado en el código)
- Hay siete temas. `AppShape` ya admite la pulsación sin transición (`pressDuration` cero, Píxel).
- Plastilina pinta un brillo en todos los `FilledButton` con `backgroundBuilder`; el contorno queda siempre encima de esa capa.
- Cómic y Selva ya transforman la pieza nueva alrededor de un punto (`StagedHangmanPainter.pivoted`) y Arrecife la funde (`newPieceOpacity`).

## Qué cambia para el usuario
- **Polo Norte** («North Pole») es la octava opción de la lista, con su tecla de muestra.
- Nieve y hielo: azul muy claro de día y noche polar en oscuro, con una loma nevada y copos fijos detrás de cada pantalla. En oscuro, además, dos franjas de aurora.
- Teclas y botones redondeados, con nieve en el borde superior, contorno fino y canto corto. Letra Baloo 2 en negrita.
- Al pulsar, la pieza baja de golpe; con movimiento reducido se atenúa.
- Un pingüino con bufanda cuelga de una horca de bloques de hielo. Cada pieza nueva llega rodando desde la izquierda mientras aparece. Con movimiento reducido está ahí de golpe. Al perder, el pingüino se duerme.
- Los demás temas, sin cambios.

## Textos (validados por el usuario, 2026-12-23)
- Nombre: «Polo Norte» / «North Pole».
- Dibujo: «Un pingüino sonriente con bufanda, colgado de una horca de hielo» / «A smiling penguin in a scarf, hanging from an ice gallows».

## Fuera de alcance
El de la HU: fondo animado, sonidos, persistencia y colores de `web/`. Tampoco hay nieve en paneles, chips y diálogos: solo en lo que se pulsa.
