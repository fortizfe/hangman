# 007 · Partida de un jugador con el estilo Bloques — spec

HU: [`.hu/002-rediseno-bloques/HU-03-partida-un-jugador-bloques.md`](../../.hu/002-rediseno-bloques/HU-03-partida-un-jugador-bloques.md)
· Jira: [HANGMAN-10](https://fortizfe.atlassian.net/browse/HANGMAN-10)

## Alcance
- HU-03.1: dificultad con tres fichas, sin scroll en 393×852 y 852×393.
- HU-03.2: partida sin scroll en 393×852 y 852×393:
  - barra (Salir, pista, sonido);
  - fallos con puntos;
  - dibujo flexible;
  - palabra;
  - teclado-rejilla de fichas que se hunden: acierto girasol ✓, fallo gris tachado ✗.
- HU-03.3: fin de palabra con las letras no adivinadas en otro estilo de hueco y los botones en la zona del pulgar.

La partida de 2 jugadores comparte `HangmanRoundView`, el teclado, los huecos y el contador: cambia con esta HU sin trabajo propio (su marcador y sus vistas son HU-04).

## Decisiones confirmadas
- 7 columnas cuando caben teclas de 48 px; si no (iPhone SE 375 px, Android 360 px), 6 columnas; nunca teclas de menos de 48 px — usuario (2026-12-19).
- Rejilla alfabética, sin scroll en 393×852, horizontal adaptado, textos actuales, ✓/✗ — HU.

## Por defecto (sin pregunta, anotado)
- El fin de palabra sigue siendo un panel dentro de la partida, en el sitio del teclado. Ya tiene el foco y los anuncios resueltos y lo comparte 2 jugadores.
- Las teclas probadas no se hunden al tocarlas: están deshabilitadas.
- Con texto al 200 % o en ventanas de menos de 500 px de alto en compacto, la partida pasa a scroll, igual que la portada.

## Fuera de alcance
- Marcador y vistas propias de 2 jugadores: HU-04.
- Dificultad en la barra, y cambios de reglas, palabras o fallos: HU.
