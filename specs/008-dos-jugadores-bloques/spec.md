# 008 · Dos jugadores con el estilo Bloques — spec

HU: [HU-04](../../.hu/002-rediseno-bloques/HU-04-dos-jugadores-bloques.md) · Jira: HANGMAN-11

## Historias
- **HU-04.1** Preparar el duelo con campos y fichas grandes.
- **HU-04.2** Escribir la palabra secreta y pasar el móvil sin que el otro la vea.
- **HU-04.3** Marcador, fin de ronda, fin del duelo y diálogo de salir con el mismo estilo.

## Alcance
- **Elección con fichas**: «¿A cuántos puntos?» (3/5/7) y el selector de idioma de la portada usan la misma pieza nueva, `BlockChoice`, en lugar del control segmentado. La opción elegida va en girasol con ✓, y el lector la anuncia como seleccionada dentro de un grupo con nombre.
- **Diálogo «¿Salir de la partida?»** propio en todas las plataformas:
  - tarjeta con contorno y sombra de pieza;
  - «Seguir jugando» como ficha principal, con el foco al abrir;
  - «Salir» como ficha secundaria.
- **Piezas quietas** (`BlockPanel`): las tarjetas del marcador, el diálogo y el icono del traspaso llevan contorno de 3 px y la sombra sólida de 6 px. No se hunden porque no se pulsan.
- **Horizontal sin scroll** (852×393):
  - «Preparad la partida»: los dos nombres en fila; los puntos y «Empezar», también en fila;
  - fin del duelo: sin el trofeo decorativo, título más pequeño y «Revancha» y «Menú» en fila (como el fin de palabra de HU-03).
- **Confeti** con las cinco piezas: tomate, girasol, menta, lila y cobalto. Con reducir movimiento sigue quieto.
- **Vertical** (393×852): todo cabe ya. Se añade un test de una palabra de 12 letras con el marcador.

## Fuera de alcance
- Reglas, metas y validaciones: sin cambios.
- Avatares o colores por jugador: si se piden.
- Medir la portada en vez del umbral de texto (nota `ponytail:` de `HomeCompactLayout`): ya no depende del control segmentado, pero el cambio no hace falta para esta HU. Vale la pena cuando la portada desborde en algún tamaño.

## Decisiones confirmadas
- Tres fichas para los puntos — usuario (2026-12-19).
- Diálogo Bloques en todas las plataformas — usuario (2026-12-19).
- Mismas fichas para el idioma de la portada — usuario (2026-12-19).
- Textos, ViewModels y dominio sin cambios — HU-04.
