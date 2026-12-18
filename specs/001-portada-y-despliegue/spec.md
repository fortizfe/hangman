# Spec 001 — Portada kawaii ES/EN publicada en Vercel
HU: [.hu/001-ahorcado-kawaii/HU-01-portada-y-despliegue.md](../../.hu/001-ahorcado-kawaii/HU-01-portada-y-despliegue.md) · Jira: [HANGMAN-2](https://fortizfe.atlassian.net/browse/HANGMAN-2)

## Historias (de la HU)
- HU-01.1 Portada con «1 jugador» y «2 jugadores» (que llevan, por ahora, a «Próximamente»).
- HU-01.2 Selector de idioma ES/EN; arranca con el idioma del navegador (`es-*` → español, cualquier otro → inglés); sin persistencia.
- HU-01.3 CI con gates (format, analyze, test) y despliegue en Vercel: preview en cada PR y producción en `main`.

Los criterios Given/When/Then de la HU son el contrato; este spec no los repite.

## Alcance técnico de esta HU
- Proyecto Flutter `hangman` (org `com.fortizfe`) con plataformas **web, android e ios**; el CI solo compila web.
- Tema kawaii (claro y oscuro, según el sistema) con Fredoka incluida en la app.
- Routing con URLs limpias (`/`, `/one-player`, `/two-players`) y rewrite a `index.html` en Vercel.
- README de desarrollo y `CLAUDE.md` con el Project profile.

## Decisiones tomadas en el diseño
- Org `com.fortizfe` → application id `com.fortizfe.hangman` — usuario (2026-12-18)
- Carpetas nativas android + ios creadas ya; no se compilan en CI — usuario (2026-12-18)
- Fuente Fredoka (OFL) incluida como asset, sin Google Fonts en tiempo de ejecución — usuario (2026-12-18)
- Breakpoint compacto/expandido en **600 px** (lo fija la HU; la skill propone 840 por defecto, pero una portada de dos botones ya está cómoda en dos columnas desde 600).
- Tema oscuro desde el principio (regla de `flutter-design`), siguiendo el sistema.

## Fuera de alcance
- Pantallas de juego — HU-02/HU-03.
- Builds Android/iOS en CI, iconos y splash nativos — al preparar la primera release móvil.
- Favicon/iconos PWA propios — cuando haya logo definitivo (se cambian el título, la descripción y el color del manifest).
- Elegir tema claro/oscuro a mano — si se pide (hoy sigue al sistema).
- Dominio propio en Vercel — si se quiere una URL bonita.
