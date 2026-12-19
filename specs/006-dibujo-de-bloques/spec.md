# 006 · Dibujo de bloques con el monstruito — spec

HU: [`.hu/002-rediseno-bloques/HU-02-dibujo-de-bloques.md`](../../.hu/002-rediseno-bloques/HU-02-dibujo-de-bloques.md)
· Jira: [HANGMAN-9](https://fortizfe.atlassian.net/browse/HANGMAN-9)

## Alcance
- HU-02.1: el dibujo de 12 piezas de la maqueta D («Opción D · Bloques»), en claro y oscuro, con solo tokens del tema.
- HU-02.2: la pieza nueva cae y encaja con un muelle; con reducir movimiento, fundido.
- HU-02.3: el monstruo sonríe mientras juega y al ganar; al perder se duerme (ojos cerrados).
- Texto nuevo de la ilustración de la portada en ES/EN.

Clientes: web (y, por construcción, Android/iOS).

## Decisiones confirmadas
- Travesaño con una pieza cobalto nueva en la paleta: `#2F5BEA` claro, `#5B7FFF` oscuro (como la maqueta) — usuario (2026-12-19).
- Texto de la ilustración: ES «Un monstruito lila con cuernos y sonriente, junto a una horca de bloques de colores»; EN «A smiling purple monster with horns, next to a gallows made of colourful blocks» — usuario (2026-12-19).
- Geometría: la del SVG de la maqueta D (lienzo 200×240) — artefacto del rediseño.
- Contorno: `palette.outline` (claro en oscuro, `#8C8CB8`), no el `#05050F` de la maqueta — HU-01.
- 12 fases y `stageFor` sin cambios — HU.

## Por defecto (sin pregunta, anotado)
- El cambio de humor (ganar/perder) es instantáneo: la HU no pide transición y la cara cambia a la vez que aparece el panel final.
- Los brillos de las piezas, el blanco de los ojos, el diente y la barriga son blanco puro en ambos temas, como en la maqueta (rol `shine`).

## Fuera de alcance
- Saltito de celebración al ganar: si tras probarlo se quiere más «delight».
- Sonido propio del encaje: se reutiliza el de fallo.
- Dibujos de los otros temas: `docs/temas-futuros.md`.
