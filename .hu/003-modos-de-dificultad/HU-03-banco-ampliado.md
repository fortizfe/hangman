# Banco ampliado a unas 300 palabras por idioma — HU-03
Plan: [README](README.md) · Jira: [HANGMAN-15](https://fortizfe.atlassian.net/browse/HANGMAN-15) · Epic: [HANGMAN-12](https://fortizfe.atlassian.net/browse/HANGMAN-12)

## Contexto y valor
Tras HU-01, cada modo tiene unas 45 palabras por idioma, y con varias partidas
seguidas se acaban enseguida y empiezan a repetirse. Esta HU amplía el banco
para que cada modo tenga unas 100 palabras y quita las de menos de 4 letras,
que ya no se usan.
Éxito: unas 300 palabras por idioma (al menos 270), cada modo con al menos 90,
y se mantiene la media de fallos fácil < medio < difícil.

## Historias
- **HU-03.1** Como niño que juega muchas partidas quiero muchas palabras distintas en cada modo para que no se repitan enseguida. — P2, web

## Criterios de aceptación
- **Given** `assets/words/es.json` y `en.json` **When** se cargan **Then** cada uno tiene al menos 270 palabras, todas de 4 a 12 letras del teclado de su idioma (acentos y «ñ» permitidos en ES; sin espacios, guiones ni números) y sin repetirse.
- **Given** el banco **When** se reparte por modos (HU-01) **Then** cada modo tiene al menos 90 palabras por idioma y la media de fallos simulados es fácil < medio < difícil.
- **Given** las categorías **When** se cargan **Then** son las mismas 7 de hoy, cada una con al menos 25 palabras.
- **Given** cualquier palabra **When** se revisa **Then** es apta para niños: vocabulario cotidiano y sin palabras malsonantes, violentas o con doble sentido. La revisa el usuario en la PR.
- **Given** el banco viejo **When** se reescribe **Then** ya no tiene palabras de menos de 4 letras.
- **Given** una palabra en ES **When** se escribe **Then** lleva su ortografía correcta (tildes y diéresis), y se adivina sin acentos como hoy.

## Dependencias
Bloqueada por: HU-01 (la puntuación para equilibrar los modos) · Bloquea a: —

## Decisiones confirmadas
- Unas 300 palabras por idioma, con las mismas 7 categorías y de 4 a 12 letras — usuario (2026-12-19)
- Se quitan las de menos de 4 letras — usuario (2026-12-19)
- Las palabras viven en JSON locales, sin red — `CLAUDE.md`

## Buenas prácticas exigidas
- Tests: Test-First. El test de los JSON reales de HU-01 sube sus mínimos (90 por modo, 270 por idioma, 25 por categoría) y comprueba la longitud, el alfabeto y que no haya repetidas.
- Diseño: sin cambios de código salvo los mínimos del test; solo datos.
- Accesibilidad: —
- Seguridad: contenido apto para niños, revisado por el usuario.
- Errores y observabilidad: —
- Documentación: —

## Definition of Done
- [ ] Todos los criterios Given/When/Then pasan con tests automatizados
- [ ] Buenas prácticas exigidas cumplidas y revisadas
- [ ] format, analyze y test en verde en local y CI
- [ ] Lista revisada por el usuario en la PR

## Fuera de alcance
- Categorías nuevas: si el banco se queda corto otra vez.
- Palabras de más de 12 letras.
- Herramienta para editar el banco: se edita el JSON a mano.

## Handoff
`architect` decide: cómo se reparte el trabajo de añadir unas 160 palabras por
idioma (por categoría o por modo, para equilibrar) y si conviene un script en
`tool/` que muestre la puntuación de cada palabra mientras se edita.
