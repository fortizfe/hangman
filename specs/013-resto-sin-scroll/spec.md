# 013 · Resto de pantallas sin scroll — spec

HU: [`.hu/004-sin-scroll-en-moviles/HU-02-resto-de-pantallas-sin-scroll.md`](../../.hu/004-sin-scroll-en-moviles/HU-02-resto-de-pantallas-sin-scroll.md) · Jira: [HANGMAN-18](https://fortizfe.atlassian.net/browse/HANGMAN-18)

## Medición de partida (2026-12-20, tras la HU-01)
Prueba desechable con todas las pantallas en la matriz de
`test/helpers/devices.dart`. Las cifras son el scroll en px; las celdas vacías
no hacen scroll.

| Pantalla | 360×540 | 360×560 | 375×553 | 640-800×320 | 852×330 |
|---|---|---|---|---|---|
| Configuración 2J | 118 | 98 | 43 | | |
| Turno («Estoy listo/a») | | | | 31 | 21 |
| Fin de partida 2J | 16 | | 3 | 12 | 2 |
| Diálogo de salir | | | | 23 | 13 |
| Inicio | | | | 16 | 6 |

Dificultad y escribir palabra no hacen scroll en ningún viewport del rango.

## Qué cambia para el usuario
- **Pantallas bajas** (alto útil < 740 px, como en la HU-01: móviles en el
  navegador y en horizontal): las fases sin tablero (configuración, escribir,
  turno, fin de partida) tienen márgenes de 8 px en lugar de 16.
- **Configuración 2J en vertical bajo**: el título baja de tamaño para caber
  en una línea, y los huecos pasan de 32 a 16 px. Con los márgenes de 8 px, los
  tres botones de puntos caben en una fila.
- **Turno en horizontal bajo** (< 500 px de alto): sin el icono decorativo
  ⇄, como ya pasa con el trofeo del fin de partida.
- **Fin de partida 2J en pantallas bajas**: el marcador en una fila (la
  variante de la HU-01) y los huecos más pequeños.
- **Diálogo de salir en horizontal bajo**: «Seguir jugando» y «Salir» uno
  junto al otro, como «Revancha» y «Menú».
- **Inicio en horizontal bajo**: márgenes y huecos de 8 px en lugar de 16.
- **Móviles altos y tablets**: como hoy.
- **El rango queda escrito en `CLAUDE.md`**, junto con el helper de tests que
  lo comprueba.

## Fuera de alcance
- Sin scroll con el teclado del sistema abierto (configuración y escribir):
  el teclado tapa media pantalla y el scroll deja ver el campo.
- Pantallas de carga y de error de palabras: centran su contenido y no se han
  visto cortadas.
- Viewports por debajo del rango (320×568, 568×320, 800×290).
