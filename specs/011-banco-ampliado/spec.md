# 011 · Banco ampliado a unas 300 palabras por idioma — spec

HU: [HU-03](../../.hu/003-modos-de-dificultad/HU-03-banco-ampliado.md) · Jira: HANGMAN-15

## Historia
- **HU-03.1** Muchas palabras distintas en cada modo, para que no se repitan enseguida.

## Alcance
- `assets/words/es.json` y `en.json`, con unas 300 palabras cada uno (al menos
  270), de 4 a 12 letras y sin palabras de 3 letras.
- Listas **independientes** por idioma: las mismas 7 categorías, cada una con
  vocabulario infantil cotidiano propio de su idioma; no son traducciones.
- Categorías **equilibradas**: de 35 a 50 palabras cada una (Animales, la que
  más). El mínimo que vigila el test es 25.
- **Reparto por modos**: al menos 90 palabras por modo e idioma, y la media de
  fallos simulados fácil < medio < difícil (`splitByDifficulty`, de 009).
- **Aptas para niños**: sin palabras malsonantes, violentas o con doble
  sentido. ES con su ortografía (tildes y diéresis). EN en inglés británico
  o americano común, sin variantes raras.
- **Revisión**: un comentario en la PR con las palabras por idioma, categoría
  y modo, en bloques plegables.
- **Test pendiente de HU-02** (review de la PR #12): en medio, con la pista
  pedida, cambiar de idioma a mitad de palabra no la pierde. Va en un commit
  `test:` aparte.

## Fuera de alcance
- Categorías nuevas, palabras de más de 12 letras y una herramienta para
  editar el banco.
- Un script en `tool/` que muestre la puntuación de cada palabra: el test
  ya vigila el reparto, y la tabla de la PR enseña el modo de cada palabra.
  Merece la pena si el banco se vuelve a editar a menudo.

## Decisiones confirmadas
- Listas independientes por idioma — usuario (2026-12-20).
- Categorías equilibradas, de 35 a 50 — usuario (2026-12-20).
- Tabla de revisión en la PR — usuario (2026-12-20).
- Test de HU-02 en un commit aparte en esta rama — usuario (2026-12-20).
