# 009 · Modos con reglas que sí cambian la dificultad — spec

HU: [HU-01](../../.hu/003-modos-de-dificultad/HU-01-reglas-de-los-modos.md) · Jira: HANGMAN-13

## Historias
- **HU-01.1** Fácil con palabras de letras comunes; difícil, con letras raras.
- **HU-01.2** Saber antes de elegir cuántos fallos y qué pista tiene cada modo.
- **HU-01.3** Dos jugadores: la palabra secreta tiene 4 letras o más.

## Alcance
- **Puntuación de una palabra**: los fallos de un adivinador que prueba las
  letras del idioma por orden de frecuencia, hasta destapar todas las de la
  palabra. Las letras se comparan normalizadas (`normalizeLetter`: sin
  acentos ni diéresis, con «Ñ» como letra propia). Orden ES:
  `EAOSRNIDLCTUMPBGVYQHFZJÑXKW`; orden EN (y cualquier otro idioma):
  `ETAOINSHRDLCUMWFGYPBVKJXQZ`. Son las tablas de frecuencia de letras
  habituales de cada idioma (Wikipedia, «Frecuencia de aparición de letras»
  y «Letter frequency»).
- **Reparto en tercios**: las palabras del idioma con 4 letras o más se ordenan
  por puntuación y, si empatan, alfabéticamente. Se cortan en `n ~/ 3` y
  `2n ~/ 3`: el primer tercio es fácil, el segundo medio y el resto difícil.
  Con el banco actual sale:

  | Idioma | Fácil | Medio | Difícil |
  |---|---|---|---|
  | ES | 44 (media 6,0) | 45 (10,2) | 45 (15,8) |
  | EN | 45 (7,4) | 45 (12,6) | 45 (16,3) |

- **Reglas por modo**: fácil 12 fallos y categoría visible; medio 9 fallos y
  categoría visible (HU-02 la cambia a pista a petición); difícil 6 fallos y
  sin pista. El dibujo sigue con 12 fases (`stageFor`; en difícil, 2 por fallo).
- **Pantalla «Elige la dificultad»**: «12 fallos · con pista», «9 fallos ·
  pista por 1 fallo», «6 fallos · sin pista» / «12 misses · with hint», «9
  misses · hint costs 1 miss», «6 misses · no hint». El texto de medio va
  por delante de HU-02 (decisión del usuario).
- **Dos jugadores**: de 4 a 12 letras; el error dice «Tiene que tener al menos
  4 letras.» / «It needs at least 4 letters.».
- **Documentación**: `CLAUDE.md` (perfil) y `README.md` (reglas y banco).

## Fuera de alcance
- Botón de pista a petición en medio: HU-02.
- Más palabras y quitar del JSON las de 3 letras: HU-03. Hasta entonces, el
  test del JSON sigue aceptando de 3 a 12 letras, y el reparto las filtra.
- Pesos, umbrales o puntuaciones configurables o guardados en el JSON: no
  hacen falta mientras los tercios separen los modos (el test lo vigila).

## Decisiones confirmadas
- Puntuación por letras en el dominio, tercios por idioma — usuario (2026-12-19).
- Fallos 12 / 9 / 6 — usuario (2026-12-19).
- Mínimo 4 letras también en dos jugadores — usuario (2026-12-19).
- Medio ya dice «pista por 1 fallo» en HU-01 — usuario (2026-12-19).
- Empates resueltos por orden alfabético (reparto determinista) — diseño.
