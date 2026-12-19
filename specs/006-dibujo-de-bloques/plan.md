# 006 · Dibujo de bloques — plan

## Estructura

| Fichero | Cambio |
|---|---|
| `lib/ui/core/theme/app_palette.dart` | roles nuevos `cobalt` (2F5BEA / 5B7FFF) y `shine` (blanco en ambos), en `copyWith` y `lerp` |
| `lib/ui/core/theme/motion_tokens.dart` | `blockSnap` (muelle); con reducir movimiento se reutiliza `fade` |
| `lib/ui/core/widgets/kawaii_hangman_painter.dart` → `block_hangman_painter.dart` | `BlockHangmanPainter`: 12 piezas, humor, y la pieza nueva desplazada (`newPieceDrop`) y con opacidad (`newPieceOpacity`) |
| `lib/ui/core/widgets/kawaii_hangman.dart` → `block_hangman.dart` | `BlockHangman` pasa a `StatefulWidget`: anima la pieza nueva cuando sube la fase |
| `hangman_round_view.dart`, `home_compact_layout.dart`, `home_expanded_layout.dart` | renombrado |
| `lib/l10n/app_es.arb`, `app_en.arb` | `hangmanIllustration` nuevo |
| tests | `kawaii_hangman_test` → `block_hangman_test` (+ painter), contraste del cobalto, usos renombrados |

Se renombra como `KawaiiButton` → `BlockButton` en HU-01: el nombre «kawaii» ya no describe el dibujo.

## Painter (no conoce el juego)
- Entradas: `stage` (0-12), `mood`, `palette`, `newPieceDrop` (px del lienzo de diseño por encima de su sitio; negativo = pasa un poco de su sitio al rebotar) y `newPieceOpacity` (0-1). Ambos solo afectan a la pieza `stage - 1`.
- Piezas en orden, cada una una función que pinta en el lienzo 200×240 (contorno 4 en bloques, 3 en detalles):
  1. base — tomate (+ brillo)
  2. poste — girasol (+ brillo)
  3. travesaño — cobalto (+ brillo)
  4. refuerzo diagonal — menta, girado −45°
  5. cuerda — línea de contorno + nudo girasol
  6. cabeza con cuernos — cuernos girasol, cabeza lila
  7. cara — ojos (blancos con pupila) y sonrisa con diente; dormido: párpados cerrados (arcos), misma sonrisa
  8. cuerpo — menta con barriga clara (blanco al 45 %)
  9-12. brazos y piernas — trazo de contorno ancho + trazo lila encima
- `static const dropDistance = 14.0` (lienzo de diseño), geometría interna del dibujo.
- `shouldRepaint` compara todos los campos.

## Animación (`BlockHangman`)
- `AnimationController.unbounded`, valor `t` (1 = en reposo). Inicial = 1: la portada y la vuelta a una partida no animan.
- Sube la fase: con movimiento, `animateWith(SpringSimulation(MotionTokens.blockSnap, 0, 1, 0))` y `drop = (1 - t) * dropDistance`, opacidad 1. El sub-amortiguamiento lleva `t` un poco por encima de 1: la pieza baja unos px de más y vuelve, como al encajar.
- Con reducir movimiento: `t` de 0 a 1 lineal en `MotionTokens.fade`, `drop = 0`, `opacity = t`.
- Baja o se mantiene la fase (nueva palabra, cambio de humor): `t = 1` sin animar.
- Dos fallos seguidos: el segundo reinicia el muelle para la nueva pieza; la anterior ya se pinta en su sitio. El teclado nunca espera a la animación (no hay `IgnorePointer` ni esperas).
- Muelle: `SpringDescription.withDurationAndBounce(duration: 350 ms, bounce: 0.3)`: rebote corto porque el fallo «carga impulso» (apple-design: rebote solo con momentum); 350 ms, como un encaje rápido.

## Accesibilidad
- `Semantics(image, label)` como hasta ahora: `drawingProgress` en partida y `hangmanIllustration` en portada.
- Reducir movimiento: solo opacidad. Sin destellos.
- Contraste: cada pieza ≥ 3:1 con el fondo o con contorno (el cobalto: 5,02 en claro y 5,09 en oscuro; test de contraste).

## Tests (test-first)
- Paleta: cobalto ≥ 3:1 sobre `background` en ambos temas y más claro en oscuro.
- Painter: `stageFor` (se conserva), `shouldRepaint` por cada campo, rechaza fases fuera de 0-12 y opacidad fuera de 0-1, y pinta sin error las 13 fases × 2 humores × 2 temas.
- `BlockHangman`:
  - fase y humor llegan al painter;
  - al montarse no anima;
  - al subir de fase la pieza nueva empieza desplazada, se mueve y acaba en 0;
  - con reducir movimiento empieza transparente sin desplazamiento y acaba opaca;
  - dos subidas seguidas acaban en reposo con la fase final;
  - bajar de fase no anima;
  - semántica.
- No se comparan píxeles: las 12 fases se revisan a ojo con PNG generados aparte (no se commitean).

## Alternativas descartadas
- Piezas como widgets (`Stack` de `CustomPaint`): 12 widgets y su posición duplicada fuera del painter, para animar solo una.
- Animar todas las piezas que cambian a la vez: en 8 fallos una fase puede añadir 2 piezas; anima solo la última, que es el instante del fallo.
- `AnimatedSwitcher` con fundido entre fases (lo actual): no da la sensación de encajar.
