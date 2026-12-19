# Ahorcado kawaii — Plan de desarrollo
Jira: [HANGMAN-1](https://fortizfe.atlassian.net/browse/HANGMAN-1)

## Objetivo
Un juego de ahorcado para niños, con estilo kawaii, jugable en el navegador: un
jugador contra palabras aleatorias (fácil/medio/difícil, español e inglés) o dos
jugadores que se proponen palabras por turnos con marcador.
Señal de éxito: un niño puede abrir la URL de Vercel, elegir modo y terminar una
partida sin ayuda en móvil y escritorio. — fuente: usuario (2026-12-18)

## Contexto del proyecto
Greenfield (carpeta vacía, sin git). Stack decidido por el usuario: Flutter,
solo web en esta entrega, estructura preparada para Android e iOS. Repo
`fortizfe/hangman` (público) en GitHub; despliegue en Vercel desde GitHub
Actions (`vercel deploy --prebuilt`).

## HUs
| HU | Título | Prioridad | Clientes | Depende de | Jira |
|----|--------|-----------|----------|------------|------|
| [HU-01](HU-01-portada-y-despliegue.md) | Portada kawaii ES/EN publicada en Vercel | P1 | web | — | [HANGMAN-2](https://fortizfe.atlassian.net/browse/HANGMAN-2) |
| [HU-02](HU-02-partida-un-jugador.md) | Partida de un jugador | P1 | web | HU-01 | [HANGMAN-3](https://fortizfe.atlassian.net/browse/HANGMAN-3) |
| [HU-03](HU-03-partida-dos-jugadores.md) | Partida de dos jugadores | P1 | web | HU-02 | [HANGMAN-4](https://fortizfe.atlassian.net/browse/HANGMAN-4) |
| [HU-04](HU-04-efectos-de-sonido.md) | Efectos de sonido con botón de silencio | P2 | web | HU-02 | [HANGMAN-5](https://fortizfe.atlassian.net/browse/HANGMAN-5) |
| [HU-05](HU-05-pulido-visual.md) | Pulido visual de inicio y partida | P3 | web | HU-02 | [HANGMAN-6](https://fortizfe.atlassian.net/browse/HANGMAN-6) |

## Orden de ejecución
HU-01 → HU-02 → (HU-03, HU-04 en cualquier orden; se harán en secuencia, una
rama y una PR por HU).

## Buenas prácticas del plan
- Tests: Test-First (`test-first`): unit para la lógica del juego, widget para
  pantallas, un `integration_test` del camino feliz por modo.
- Diseño: `flutter-architecture` (View / ViewModel / Repository), SOLID, KISS,
  YAGNI, una clase por fichero; UI con `flutter-design`.
- Accesibilidad: WCAG 2.1 AA (contraste AA con paleta pastel, objetivos ≥ 48 px,
  `Semantics`, uso completo con teclado en web, escalado de texto, movimiento
  reducido).
- Seguridad y privacidad: público infantil; sin tracking, cookies ni datos
  personales. Los nombres del modo 2 jugadores viven solo en memoria.
  `VERCEL_TOKEN` solo como secret de GitHub.
- Errores y observabilidad: sin analítica ni monitorización; errores solo en
  consola de depuración.
- Documentación: README de desarrollo (ejecutar, testear, desplegar, secrets) y
  `CLAUDE.md` con el Project profile.
- Quality gates: `dart format --set-exit-if-changed`, `flutter analyze`,
  `flutter test` en CI antes de desplegar.

## Fuera de alcance
- Builds de Android/iOS — cuando se decida publicar en tiendas (la estructura
  queda preparada).
- Persistencia entre visitas (preferencias, marcadores, récords) — si los
  usuarios lo piden.
- Analítica / monitorización de errores — si hace falta medir uso.
- Guía de usuario para familias — si el juego crece en reglas.
- Pista en el modo 2 jugadores — descartado por el usuario.
- Multijugador online — otro producto.

## Decisiones confirmadas
- Flutter, solo web ahora, pensado para Android/iOS — usuario (2026-12-18)
- Estilo kawaii apto para niños — usuario (2026-12-18)
- Palabras: listas propias aptas para niños en assets JSON, por categoría, ES y EN — usuario (2026-12-18)
- Dificultad: fácil 3-5 letras, 12 fallos, con pista de categoría; medio 6-8 letras, 10 fallos, con pista; difícil 9+ letras, 8 fallos, sin pista — usuario (2026-12-18, revisado al aprobar el diseño de HU-01)
- Dibujo del ahorcado de 12 fases como mínimo — usuario (2026-12-18)
- Figura: ahorcado clásico dibujado en kawaii — usuario (2026-12-18)
- Idioma: un selector cambia interfaz y palabras; arranca con el idioma del navegador/dispositivo — usuario (2026-12-18)
- Tildes libres (A revela a/á/à…), tecla Ñ propia en español — usuario (2026-12-18)
- 2 jugadores: nombres opcionales (por defecto «Jugador 1/2»), meta 3/5/7 puntos, gana el primero en llegar — usuario (2026-12-18)
- 2 jugadores: los roles se cambian tras cada palabra; si se acierta, punto para quien adivina; si se falla, punto para quien escribió — usuario (2026-12-18)
- 2 jugadores: palabra en campo oculto (con botón de ver), sin pista, 3-12 letras, solo letras; luego pantalla «pasa el dispositivo» — usuario (2026-12-18)
- Sin persistencia: todo se reinicia al recargar — usuario (2026-12-18)
- Efectos de sonido con botón de silencio — usuario (2026-12-18)
- Despliegue: GitHub Actions → `vercel deploy --prebuilt`; preview en PR, producción en `main`; secret `VERCEL_TOKEN` — usuario (2026-12-18)
- Repo `fortizfe/hangman` público — usuario (2026-12-18)
- Jira: Epic + Stories en un proyecto nuevo con clave HANGMAN — usuario (2026-12-18)
- Calidad: Test-First + `flutter-architecture`, WCAG 2.1 AA, sin analítica, README + CLAUDE.md — usuario (2026-12-18)

## Handoff
Siguiente paso: `architect` con `.hu/001-ahorcado-kawaii/HU-01-portada-y-despliegue.md`.
