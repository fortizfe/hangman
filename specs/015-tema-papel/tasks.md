# 015 · Tema Papel — tareas

Rama: `hu-005-02-tema-papel-HANGMAN-19` · PR: `feat: tema Papel de cartulina recortada (HANGMAN-19)`

0. **Commit del diseño**: `docs: diseño del tema Papel (HANGMAN-19)` (HU actualizada + `specs/015-tema-papel/`).
1. **Forma por tema**, con `flutter-design` + `test-first`: `AppShape` (Bloques), `AppTheme` la incluye, y los widgets de pieza la leen en vez de `AppSpacing`; roles `hit`/`onHit` en `AppPalette`. Sin cambio visual: los tests de hoy siguen verdes. `refactor: forma de las piezas en el tema (HANGMAN-19)`
2. **Dibujo por fases compartido**, con `flutter-architecture` + `test-first`: `StagedHangmanPainter`, `BlockHangmanPainter` lo extiende, `BlockHangman` → `HangmanDrawing` con descripción por defecto. Sin cambio visual. `refactor: dibujo del ahorcado independiente del tema (HANGMAN-19)`
3. **Tema Papel**, con `flutter-design` + `test-first`: Baloo 2 (asset, licencia, `pubspec`, `flutter_test_config`), `AppPalette.paperLight/paperDark`, `AppShape.paper`, `PaperDrawingPalette`, `AppTheme.paperLight/paperDark`, `AppThemeStyle.paper`, ARB; tests de contraste, tema y panel. `feat: tema Papel con su paleta, piezas y tipografía (HANGMAN-19)`
4. **Dibujo de Papel**, con `flutter-design` + `test-first`: `PaperHangmanPainter` desde `papel-dibujo.svg`; `HangmanDrawing` lo elige con Papel; descripción del niño. `feat: dibujo de papel con el niño de la bufanda (HANGMAN-19)`
5. **Matriz con Papel**, con `test-first`: `test/helpers/themes.dart` y las pantallas recorriendo los cuatro temas en `supportedDevices` + `belowRange`; ajustar solo alturas de texto de Papel si algo no cabe. `test: todas las pantallas sin scroll también con Papel (HANGMAN-19)`
6. **Documentación**: `CLAUDE.md` y `docs/temas-futuros.md`. `docs: tema Papel en el perfil (HANGMAN-19)`
7. **Revisión**: format, analyze, test; dependencia y una clase por fichero; el usuario prueba Papel en un móvil real (claro y oscuro, vertical y horizontal).
