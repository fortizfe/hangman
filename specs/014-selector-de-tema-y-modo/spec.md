# 014 · Selector de tema y modo — spec

HU: [`.hu/005-temas/HU-01-selector-de-tema-y-modo.md`](../../.hu/005-temas/HU-01-selector-de-tema-y-modo.md) · Jira: [HANGMAN-20](https://fortizfe.atlassian.net/browse/HANGMAN-20) · Epic: [HANGMAN-21](https://fortizfe.atlassian.net/browse/HANGMAN-21)

## Estado actual (verificado en el código)
- `App` (`lib/app/app.dart`) pasa `AppTheme.light()` y `AppTheme.dark()` a
  `MaterialApp.router` y no fija `themeMode`: el modo sigue al sistema.
- `LocaleViewModel` (`lib/ui/core/view_models/`) es el patrón de estado en
  memoria por visita: `HomeScreen` lo recibe y lo reparte a los dos layouts, que
  lo ponen en la `AppTopBar` con `LanguageSelector`.
- `AppTopBar` pone las `actions` y el botón de sonido a la derecha dentro de un
  `Wrap`: si no caben, pasan a otra línea.
- Un diálogo del proyecto (`ExitMatchDialog`) usa `showDialog` con `Dialog` +
  `BlockPanel`; la ruta del diálogo ya da Esc, cierre al tocar fuera, foco
  atrapado y foco devuelto al cerrar.
- `BlockChoice<T>` ya resuelve un grupo de opciones con `Semantics`, opción
  marcada con ✓ y objetivos de 48 px. La cadena `done` («Listo») ya existe.

## Qué cambia para el usuario
- **Botón «Tema»** en la barra superior de la portada, junto al idioma y el
  sonido (icono de paleta, 48 px, con etiqueta para lectores de pantalla).
- **Panel «Tema»** (diálogo en bloque) con dos grupos:
  - **Estilo**: una opción por tema de la lista, con su nombre traducido y una
    tecla de muestra pintada con ese tema en el modo activo. Hoy solo
    **Bloques**, marcado.
  - **Modo**: **Auto** (sigue al sistema, marcado al entrar), **Claro** y
    **Oscuro**.
  - **Listo** cierra el panel; también Esc o tocar fuera.
- Cada toque se aplica **al instante** a toda la app y dura mientras dure la
  visita. Al recargar, Bloques y Auto.
- En horizontal bajo (< 500 px de alto) los dos grupos van lado a lado para que
  el panel quepa sin scroll; en vertical, uno bajo otro.

## Fuera de alcance
- Otros temas además de Bloques: HU-02 (Papel) añade el segundo, solo con
  añadirlo a la lista.
- Recordar la elección entre visitas: mientras el perfil prohíba persistir.
- Selector fuera de la portada, y colores de `web/` según el tema.
- Pantalla de ajustes aparte.
