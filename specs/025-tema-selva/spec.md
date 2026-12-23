# 025 · Tema Selva — spec

HU: [`.hu/007-temas-de-aventura/HU-02-tema-selva.md`](../../.hu/007-temas-de-aventura/HU-02-tema-selva.md) · Jira: [HANGMAN-35](https://fortizfe.atlassian.net/browse/HANGMAN-35)

## Estado actual (verificado en el código)
- Hay seis temas. `AppShape` ya admite esquinas desiguales (`BorderRadius`) y giro al pulsar (`pressedTilt`), y el anillo de foco sigue las esquinas de la pieza.
- Ninguna `PieceArrival` gira la pieza. Cómic ya transforma la pieza nueva alrededor de un punto (`_burst`).

## Qué cambia para el usuario
- **Selva** («Jungle») es la séptima opción de la lista, con su tecla de muestra.
- Un claro de la jungla: verde claro de día y verde noche en oscuro, con seis hojas enormes y fijas detrás de cada pantalla.
- Teclas y botones con esquinas de hoja (dos amplias y dos cerradas), contorno fino y canto corto. Letra Chewy.
- Al pulsar, la hoja se mece 3° y baja; con movimiento reducido se atenúa.
- Un mono cuelga de un árbol por una liana. Cada pieza nueva entra colgada y se mece hasta quedarse quieta. Con movimiento reducido está ahí de golpe. Al perder, el mono se duerme.
- Los demás temas, sin cambios.

## Textos (validados por el usuario, 2026-12-23)
- Nombre: «Selva» / «Jungle».
- Dibujo: «Un mono sonriente colgado de un árbol» / «A smiling monkey hanging from a tree».

## Fuera de alcance
El de la HU: fondo animado, sonidos, persistencia y colores de `web/`.
