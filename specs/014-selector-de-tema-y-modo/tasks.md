# 014 · Selector de tema y modo — tareas

Rama: `hu-005-01-selector-de-tema-y-modo-HANGMAN-20` · PR: `feat: selector de tema y modo claro/oscuro en la portada (HANGMAN-20)`

0. **Commit del diseño**: `docs: diseño del selector de tema y modo (HANGMAN-20)` (`.hu/005-temas/` + `specs/014-…`).
1. **Estado del tema y cableado**, con `flutter-architecture` + `test-first`: `app_theme_style.dart`, `theme_view_model.dart` y sus tests; `App`, `buildRouter` y `main.dart` con `themeMode` y `style`; `app_test`. `feat: modo y estilo del tema en memoria (HANGMAN-20)`
2. **Panel de tema**, con `flutter-design` + `test-first`: cadenas ARB (es/en), muestra opcional en `BlockChoice`, `theme_panel.dart` y sus tests (grupos, cierre con Listo/Esc/fuera, tema de prueba inyectado, a11y, 200 %, reducir movimiento). `feat: panel para elegir el tema y el modo (HANGMAN-20)`
3. **Botón en la portada**, con `flutter-design` + `test-first`: `theme_button.dart`, `HomeScreen` y los dos layouts, router; primero medir en la matriz si el `Wrap` de la barra rompe el sin-scroll a 360×540 y 375×553 y ajustar solo lo necesario; matriz con el panel abierto en `home_screen_test`. `feat: botón de tema en la portada (HANGMAN-20)`
4. **Documentación**, con `user-docs` mínimo: línea en `CLAUDE.md` (selector de tema y modo; nada persistido). `docs: selector de tema en el perfil (HANGMAN-20)`
5. **Revisión**: `dart format --output=none --set-exit-if-changed .`, `flutter analyze`, `flutter test`; comprobaciones de dependencia (`ui` no importa `data/services`) y una clase por fichero; el usuario lo prueba en un móvil real (vertical y horizontal, claro y oscuro).
