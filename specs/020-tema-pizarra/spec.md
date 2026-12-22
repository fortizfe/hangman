# 020 · Tema Pizarra — spec

HU: [`.hu/006-temas-nuevos/HU-01-tema-pizarra.md`](../../.hu/006-temas-nuevos/HU-01-tema-pizarra.md) · Jira: [HANGMAN-28](https://fortizfe.atlassian.net/browse/HANGMAN-28)

## Estado actual (verificado en el código)
- `AppShape` da un radio único por pieza (`radiusControl`, `radiusButton`) y `pressedScale`; no sabe de esquinas desiguales ni de ladear.
- `HangmanArt` decide si la pieza cae o se enciende (`lightsUp`); ningún pintor dibuja un trazo a medias.
- `ScreenScaffold` elige el fondo por la paleta de dibujo que lleva el tema.
- `ThemeStyleDropdown` muestra todo lo que haya en `AppThemeStyle.all`.

## Qué cambia para el usuario
- **Pizarra** («Chalkboard») es la quinta opción de la lista, con su tecla de muestra.
- En claro, cuaderno de cuadros y rotulador; en oscuro, pizarra verde y tiza. Sol, nube, estrella y corazón fijos y tenues de fondo.
- Teclas y botones de borde irregular, contorno de 2 px, sin sombra; Playpen Sans.
- Al pulsar, la pieza se ladea 2° y se encoge al 95 %; con movimiento reducido se atenúa.
- Cada fallo dibuja su fase trazo a trazo en 500 ms; con movimiento reducido aparece de golpe.
- Los demás temas, sin cambios.

## Textos (validados por el usuario, 2026-12-22)
- Nombre: «Pizarra» / «Chalkboard».
- Dibujo: «Un niño sonriente dibujado a mano, junto a una horca a trazos» / «A smiling hand-drawn child, next to a sketched gallows».

## Fuera de alcance
El de la HU: garabatos animados, textura real, persistencia y colores de `web/`.
