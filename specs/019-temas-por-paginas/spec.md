# 019 · Temas por páginas — spec

HU: [`.hu/005-temas/HU-06-temas-por-paginas.md`](../../.hu/005-temas/HU-06-temas-por-paginas.md) · Jira: [HANGMAN-25](https://fortizfe.atlassian.net/browse/HANGMAN-25)

## Estado actual (verificado en el código)
- `ThemePanel` pinta todos los `viewModel.styles` en un solo `BlockChoice`, un
  `Wrap` que crece en filas con cada tema.
- Hueco libre con cuatro temas (medido, márgenes incluidos): 131 px a 360×540 y
  35 px a 640×320.

## Qué cambia para el usuario
- Con cinco temas o más, la fila del título «Estilo» lleva ‹ «1 de 3» › y
  debajo se ven cuatro temas. Las flechas cambian de página, no de tema.
- El panel se abre por la página del tema activo.
- En horizontal bajo y con varias páginas, «Listo» va en la fila de «Modo».
- Con cuatro temas o menos, nada cambia.

## Fuera de alcance
Lo de la HU. Además, animar el cambio de página: si al probarlo resulta brusco.
