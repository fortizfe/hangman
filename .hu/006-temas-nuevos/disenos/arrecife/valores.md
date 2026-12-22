# Arrecife — valores de la maqueta

Letra: **Quicksand**, peso 700 en la interfaz y 700 en los títulos.

## Paleta

| Rol (`AppPalette`) | Claro | Oscuro |
|---|---|---|
| background | `#C3F0EA` | `#04232D` |
| surface | `#F2FFFD` | `#0D4152` |
| ink | `#07363F` | `#E9FFFC` |
| inkSoft | `#1F545D` | `#A5D8D8` |
| accent, focusRing | `#0B6670` | `#6FF0D0` |
| onAccent | `#FFFFFF` | `#00332B` |
| outline | `#2F7F86` | `#4F9FA8` |
| hit | `#FFD36B` | `#FFD36B` |
| onHit | `#3F2A00` | `#3F2A00` |
| muted (tecla fallada) | `#A5E2DC` | `#062C38` |
| tomato (fallos que quedan) | `#E5543F` | `#FF8A75` |
| fondo: segunda capa del escenario | `#8EDDD8` | `#07394A` |
| borde o canto del botón principal | `#0B6670` | `#6FF0D0` |
| borde o canto de la tecla acertada | `#8A6410` | `#FFD36B` |

La maqueta no define `sunflower`, `mint`, `lilac`, `cobalt`, `shine`, `onPiece`, `error` ni `onError`: se derivan en el diseño.

## Contraste del dibujo con el fondo

Fases en las que ningún color de la pieza llega a 3:1 con el fondo, y que por tanto hay que ajustar. En las demás al menos un color (a menudo el borde oscuro) sí llega:

- Ninguna.

## Forma, pulsación y llegada de piezas (CSS exacto)

### Claro

```css
.btn,.key,.chip{font-family:inherit;color:#07363F;background:#F2FFFD;border:0;cursor:pointer;-webkit-tap-highlight-color:transparent;touch-action:manipulation;transition:transform .12s ease-out,box-shadow .12s ease-out}
.btn.acc{background:#0B6670;color:#FFFFFF}
.key.hit{background:#FFD36B;color:#3F2A00}
.key.miss{background:#A5E2DC;text-decoration:line-through;text-decoration-thickness:2px}
.key[disabled]{cursor:default}
button:focus-visible,a:focus-visible{outline:3px solid #0B6670;outline-offset:3px}
.key{border-radius:50%;box-shadow:inset 0 0 0 1.5px #2F7F86,inset 6px 7px 0 -3px #ffffffcc}
.chip{border-radius:24px;box-shadow:inset 0 0 0 1.5px #2F7F86}
.btn{border-radius:30px;box-shadow:inset 0 0 0 1.5px #2F7F86}
.btn.acc{box-shadow:none}
.key.hit{box-shadow:inset 0 0 0 1.5px #8A6410}
.key.miss{box-shadow:inset 0 0 0 1.5px #2F7F86}
.key:active:not([disabled]),.btn:active,.chip:active{transform:scale(.92)}
.pc{transition:opacity .4s ease-out,transform .7s cubic-bezier(.22,1,.36,1)}
.off{opacity:0;transform:translateY(34px)}
.hide{display:none}
@media (prefers-reduced-motion: reduce){.pc,.dr,.key,.btn,.chip{transition:opacity .2s!important}
.off{transform:none!important}
.key:active,.btn:active,.chip:active{transform:none!important}
```

### Oscuro

```css
.btn,.key,.chip{font-family:inherit;color:#E9FFFC;background:#0D4152;border:0;cursor:pointer;-webkit-tap-highlight-color:transparent;touch-action:manipulation;transition:transform .12s ease-out,box-shadow .12s ease-out}
.btn.acc{background:#6FF0D0;color:#00332B}
.key.hit{background:#FFD36B;color:#3F2A00}
.key.miss{background:#062C38;text-decoration:line-through;text-decoration-thickness:2px}
.key[disabled]{cursor:default}
button:focus-visible,a:focus-visible{outline:3px solid #6FF0D0;outline-offset:3px}
.key{border-radius:50%;box-shadow:inset 0 0 0 1.5px #4F9FA8,inset 6px 7px 0 -3px #ffffff1f}
.chip{border-radius:24px;box-shadow:inset 0 0 0 1.5px #4F9FA8}
.btn{border-radius:30px;box-shadow:inset 0 0 0 1.5px #4F9FA8}
.btn.acc{box-shadow:none}
.key.hit{box-shadow:inset 0 0 0 1.5px #FFD36B}
.key.miss{box-shadow:inset 0 0 0 1.5px #4F9FA8}
.key:active:not([disabled]),.btn:active,.chip:active{transform:scale(.92)}
.pc{transition:opacity .4s ease-out,transform .7s cubic-bezier(.22,1,.36,1)}
.off{opacity:0;transform:translateY(34px)}
.hide{display:none}
@media (prefers-reduced-motion: reduce){.pc,.dr,.key,.btn,.chip{transition:opacity .2s!important}
.off{transform:none!important}
.key:active,.btn:active,.chip:active{transform:none!important}
```

`.key` tecla, `.chip` botón pequeño, `.btn` botón grande, `.btn.acc` botón principal, `.pc` pieza del dibujo, `.off` pieza que aún no ha llegado.
