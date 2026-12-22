# 017 · Tema Cristal — tareas

Rama: `hu-005-04-tema-cristal-HANGMAN-23` · PR: `feat: tema Cristal de superficies translúcidas (HANGMAN-23)`

0. **Diseño**: `docs: diseño del tema Cristal (HANGMAN-23)`.
1. **Pulsación por tema** (`flutter-design` + `test-first`): `AppShape.pressedScale` y `BlockPressable`. Sin cambio visual en Bloques y Papel. `refactor: gesto de pulsación en la forma del tema (HANGMAN-23)`
2. **Tema Cristal** (`flutter-design` + `test-first`): Nunito, paletas, `solidSurface`, `AppShape.glass`, `GlassDrawingPalette`, `AppTheme`, ARB, diálogos opacos y contraste. Aún sin registrar en `AppThemeStyle.all`. `feat: paleta, piezas y tipografía del tema Cristal (HANGMAN-23)`
3. **Dibujo** (`flutter-design` + `test-first`): `GlassHangmanPainter`, `HangmanDrawing` y su descripción. `feat: dibujo de trazo redondeado del tema Cristal (HANGMAN-23)`
4. **Cielo** (`flutter-architecture` + `test-first`): `SkyPainter`, `ScreenScaffold` y las cinco pantallas. `feat: cielo con nubes en el tema Cristal (HANGMAN-23)`
5. **Opción del panel y matriz** (`test-first`): `AppThemeStyle.glass` en `all`, Cristal en `allThemes` y `layoutThemes`; si algo no cabe, se ajusta solo la altura de texto de Cristal. `feat: Cristal elegible en el panel de tema (HANGMAN-23)`
6. **Documentación**: `CLAUDE.md` y `docs/temas-futuros.md`. `docs: tema Cristal en el perfil (HANGMAN-23)`
7. **Revisión**: format, analyze y test completos; ver la app en el navegador en claro y oscuro. La prueba en un móvil real queda para el usuario.
