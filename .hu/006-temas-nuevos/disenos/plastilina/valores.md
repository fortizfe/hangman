# Plastilina — valores de la maqueta

Letra: **Sniglet**, peso 400 en la interfaz y 800 en los títulos.

## Paleta

| Rol (`AppPalette`) | Claro | Oscuro |
|---|---|---|
| background | `#FFDCE3` | `#36231F` |
| surface | `#FFF6F7` | `#5A3E36` |
| ink | `#43202B` | `#FFF1EA` |
| inkSoft | `#6E3F4D` | `#E3C3B6` |
| accent, focusRing | `#B8325A` | `#FFB44A` |
| onAccent | `#FFFFFF` | `#3A2000` |
| outline | `#A0586C` | `#AD8576` |
| hit | `#8FD9A8` | `#8FD9A8` |
| onHit | `#143D24` | `#143D24` |
| muted (tecla fallada) | `#F3C3CD` | `#412B26` |
| tomato (fallos que quedan) | `#E0506F` | `#FF8C7A` |
| fondo: segunda capa del escenario | `#FBC9D3` | `#452E28` |
| borde o canto del botón principal | `#7E1C3A` | `#B87416` |
| borde o canto de la tecla acertada | `#3C8457` | `#4F9A6B` |

La maqueta no define `sunflower`, `mint`, `lilac`, `cobalt`, `shine`, `onPiece`, `error` ni `onError`: se derivan en el diseño.

## Contraste del dibujo con el fondo

Fases en las que ningún color de la pieza llega a 3:1 con el fondo, y que por tanto hay que ajustar. En las demás al menos un color (a menudo el borde oscuro) sí llega:

- claro, poste: 2.8:1 en su mejor color

## Forma, pulsación y llegada de piezas (CSS exacto)

### Claro

```css
.btn,.key,.chip{font-family:inherit;color:#43202B;background:#FFF6F7;border:0;cursor:pointer;-webkit-tap-highlight-color:transparent;touch-action:manipulation;transition:transform .12s ease-out,box-shadow .12s ease-out}
.btn.acc{background:#B8325A;color:#FFFFFF}
.key.hit{background:#8FD9A8;color:#143D24}
.key.miss{background:#F3C3CD;text-decoration:line-through;text-decoration-thickness:2px}
.key[disabled]{cursor:default}
button:focus-visible,a:focus-visible{outline:3px solid #B8325A;outline-offset:3px}
.key{border-radius:18px 15px 19px 16px;box-shadow:inset 0 -4px 5px #0000001f,inset 3px 4px 4px #ffffff99,0 4px 0 #A0586C}
.chip{border-radius:20px 17px 21px 18px;box-shadow:inset 0 -4px 5px #0000001f,inset 3px 4px 4px #ffffff99,0 4px 0 #A0586C}
.btn{border-radius:28px 24px 30px 25px;box-shadow:inset 0 -4px 5px #0000001f,inset 3px 4px 4px #ffffff99,0 6px 0 #A0586C}
.btn.acc{box-shadow:inset 0 -4px 5px #0000002b,inset 3px 4px 4px #ffffff55,0 6px 0 #7E1C3A}
.key.hit{box-shadow:inset 0 -4px 5px #0000001f,inset 3px 4px 4px #ffffff99,0 2px 0 #3C8457;transform:translateY(2px)}
.key.miss{box-shadow:inset 0 3px 4px #00000022,0 0 0 1.5px #A0586C}
.key:active:not([disabled]),.btn:active,.chip:active{transform:translateY(4px) scale(1.05,.88)}
.pc{transition:opacity .15s,transform .45s cubic-bezier(.34,1.35,.64,1);transform-origin:50% 100%;transform-box:fill-box}
.off{opacity:0;transform:translateY(-26px) scale(.9,1.12)}
.hide{display:none}
@media (prefers-reduced-motion: reduce){.pc,.dr,.key,.btn,.chip{transition:opacity .2s!important}
.off{transform:none!important}
.key:active,.btn:active,.chip:active{transform:none!important}
```

### Oscuro

```css
.btn,.key,.chip{font-family:inherit;color:#FFF1EA;background:#5A3E36;border:0;cursor:pointer;-webkit-tap-highlight-color:transparent;touch-action:manipulation;transition:transform .12s ease-out,box-shadow .12s ease-out}
.btn.acc{background:#FFB44A;color:#3A2000}
.key.hit{background:#8FD9A8;color:#143D24}
.key.miss{background:#412B26;text-decoration:line-through;text-decoration-thickness:2px}
.key[disabled]{cursor:default}
button:focus-visible,a:focus-visible{outline:3px solid #FFB44A;outline-offset:3px}
.key{border-radius:18px 15px 19px 16px;box-shadow:inset 0 -4px 5px #0000001f,inset 3px 4px 4px #ffffff33,0 4px 0 #AD8576}
.chip{border-radius:20px 17px 21px 18px;box-shadow:inset 0 -4px 5px #0000001f,inset 3px 4px 4px #ffffff33,0 4px 0 #AD8576}
.btn{border-radius:28px 24px 30px 25px;box-shadow:inset 0 -4px 5px #0000001f,inset 3px 4px 4px #ffffff33,0 6px 0 #AD8576}
.btn.acc{box-shadow:inset 0 -4px 5px #0000002b,inset 3px 4px 4px #ffffff55,0 6px 0 #B87416}
.key.hit{box-shadow:inset 0 -4px 5px #0000001f,inset 3px 4px 4px #ffffff33,0 2px 0 #4F9A6B;transform:translateY(2px)}
.key.miss{box-shadow:inset 0 3px 4px #00000022,0 0 0 1.5px #AD8576}
.key:active:not([disabled]),.btn:active,.chip:active{transform:translateY(4px) scale(1.05,.88)}
.pc{transition:opacity .15s,transform .45s cubic-bezier(.34,1.35,.64,1);transform-origin:50% 100%;transform-box:fill-box}
.off{opacity:0;transform:translateY(-26px) scale(.9,1.12)}
.hide{display:none}
@media (prefers-reduced-motion: reduce){.pc,.dr,.key,.btn,.chip{transition:opacity .2s!important}
.off{transform:none!important}
.key:active,.btn:active,.chip:active{transform:none!important}
```

`.key` tecla, `.chip` botón pequeño, `.btn` botón grande, `.btn.acc` botón principal, `.pc` pieza del dibujo, `.off` pieza que aún no ha llegado.
