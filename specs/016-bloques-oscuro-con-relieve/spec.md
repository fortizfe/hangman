# 016 · Bloques oscuro con relieve — spec

HU: [.hu/005-temas/HU-03-bloques-oscuro-con-relieve.md](../../.hu/005-temas/HU-03-bloques-oscuro-con-relieve.md) · Jira: [HANGMAN-22](https://fortizfe.atlassian.net/browse/HANGMAN-22)

## Historia
Como product owner quiero que en el tema Bloques en modo oscuro los bloques
resalten sobre el fondo para que no parezcan planos. — P2, web (y android/ios
sin build en CI)

## Alcance
- La sombra sólida de Bloques oscuro (`AppPalette.dark.shadow`) pasa de
  `#05050F` a `#8C8CB8`, el color del contorno. Así se repite la regla de
  Bloques claro, donde sombra y contorno son el mismo color (`#1B1B3A`).
- Contraste sombra/fondo: de 1,12:1 a 5,6:1 (criterio ≥ 1,5:1).
- Lo pintan, sin cambios de código, `BlockPressable` (teclas, botones,
  opciones) y `BlockPanel` (paneles y diálogos), que ya leen `palette.shadow`.

## Fuera de alcance
- Profundidad (6 px) y contorno (3 px): solo si el color no basta para dar relieve.
- Temas nuevos o colores de piezas: si se quiere una paleta nueva.
- `web/`: el fondo no cambia.
- Papel oscuro: si tiene el mismo problema, en otra HU.
- Probar en test la sombra de Papel: es translúcida y su luminancia sin
  componer no dice nada; solo si se rediseña su sombra.
