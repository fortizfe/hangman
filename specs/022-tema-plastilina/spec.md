# 022 · Tema Plastilina — spec

HU: [`.hu/006-temas-nuevos/HU-03-tema-plastilina.md`](../../.hu/006-temas-nuevos/HU-03-tema-plastilina.md) · Jira: [HANGMAN-30](https://fortizfe.atlassian.net/browse/HANGMAN-30)

## Estado actual (verificado en el código)
- `AppShape.pressedScale` encoge la pieza igual a lo ancho que a lo alto.
- Las piezas son de color plano: no hay brillo ni sombra interior.
- `PieceArrival.drop` baja la pieza con un muelle, sin deformarla; con movimiento reducido, funde.
- `AppTheme._build` fija los pesos de letra 500 y 600 fuera de los títulos; `singleWeight` los pone todos a 400.

## Qué cambia para el usuario
- **Plastilina** («Clay») es la séptima opción de la lista, con su tecla de muestra.
- Fondo rosa en claro y cacao en oscuro, con ondas y bolitas fijas.
- Teclas y botones blandos: esquinas desiguales, brillo arriba, sombra abajo, contorno fino y canto. Letra Sniglet.
- Al pulsar, la pieza se aplasta y se ensancha; con movimiento reducido se atenúa.
- Cada fallo deja caer su pieza estirada, que se asienta con un rebote; con movimiento reducido aparece de golpe.
- El personaje es un osito naranja que al perder se duerme.
- Los demás temas, sin cambios.

## Textos (validados por el usuario, 2026-12-22)
- Nombre: «Plastilina» / «Clay».
- Dibujo: «Un osito sonriente de plastilina naranja, junto a una horca de churros de colores» / «A smiling orange clay bear, next to a gallows made of colourful clay rolls».

## Fuera de alcance
El de la HU: huellas al arrastrar, bolitas animadas, persistencia y colores de `web/`.
