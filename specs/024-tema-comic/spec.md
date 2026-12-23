# 024 · Tema Cómic — spec

HU: [`.hu/007-temas-de-aventura/HU-01-tema-comic.md`](../../.hu/007-temas-de-aventura/HU-01-tema-comic.md) · Jira: [HANGMAN-34](https://fortizfe.atlassian.net/browse/HANGMAN-34)

## Estado actual (verificado en el código)
- Hay cinco temas. `BlockPressable` y `BlockPanel` pintan la sombra solo hacia abajo y la pieza se hunde en vertical.
- En un móvil de 360 px las teclas miden 48 px y quedan a 2 px (`LetterKeyboard.minGap`): una sombra lateral mayor queda bajo la tecla vecina.
- Ninguna `PieceArrival` cambia el tamaño de la pieza.

## Qué cambia para el usuario
- **Cómic** («Comic») es la sexta opción de la lista, con su tecla de muestra.
- Papel crema en claro y noche violeta en oscuro, con una trama de puntos fija detrás de cada pantalla.
- Piezas casi rectas, contorno de tinta grueso y sombra en diagonal, hacia abajo y a la derecha. Letra Comic Neue.
- Al pulsar, la pieza se hunde en diagonal hasta su sombra; con movimiento reducido se atenúa.
- Cada fallo hace estallar su pieza en su sitio: crece desde pequeña y se pasa un poco. Con movimiento reducido está ahí de golpe.
- Un superhéroe con antifaz y capa cuelga de una horca de paneles; al perder se duerme.
- Los demás temas, sin cambios.

## Textos (validados por el usuario, 2026-12-23)
- Nombre: «Cómic» / «Comic».
- Dibujo: «Un superhéroe sonriente colgado junto a una horca de viñeta» / «A smiling superhero hanging next to a comic-panel gallows».

## Fuera de alcance
El de la HU: fondo animado, sonidos, persistencia y colores de `web/`. Además, bocadillos y onomatopeyas («¡ZAS!»): si se piden, con su traducción.
