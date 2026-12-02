---
name: design-references
description: Fuentes, criterios y protocolo para decidir UI y UX con referencias externas (patrones, jerarquía, densidad, tipografía, color, estados, copy, accesibilidad, navegación, micro-interacciones y movimiento), verlas con navegador headless cuando son solo JS, y aterrizarlas en el stack real. Úsala al diseñar o rediseñar una pantalla, al revisar una interfaz existente, al evaluar una referencia visual, al añadir o revisar animaciones y transiciones, o cuando se pida "que no se vea genérico" o "mejorar la UX".
---

# Diseño y UX con referencias

Dónde mirar, qué preguntar, cómo **ver** la referencia, qué **extraer** y cómo aterrizarla. Una referencia no es una captura bonita: es una decisión ya resuelta por otro que puedes citar, adaptar o descartar con motivo.

**Alcance: solo fuentes.** Esta skill decide *dónde* mirar y *cómo* ver y citar; no define principios de UI. Los principios (consistencia, tokens, estados, a11y, feedback) viven en `ui-ux-pro-max`; la dirección visual y el copy en `frontend-design`; los valores de escala en `refactoring-ui`; el movimiento en `transitions-dev`. Aquí no se repiten: se referencian.

Se combina con la skill del stack (`senior-flet-architect` para Flet, `avalonia` para Avalonia, `frontend-design` para web/Tauri): **esta** decide qué y por qué; **esa** decide cómo se construye.

Flujo: Regla 0 → ejes → ver → extraer → coste (Tier) → ficha → cita.

## Reparto de skills (no duplicar)

Siete skills tocan UI. Cada una responde una pregunta distinta; la precedencia cuando chocan está en el párrafo siguiente, no en el orden de esta tabla:

| Pregunta | Skill |
|---|---|
| ¿Qué falla y con qué fuente lo justifico? | **esta** (`design-references`) |
| ¿Hacia dónde va la identidad visual? | `frontend-design` |
| ¿Qué valores de escala uso? | `refactoring-ui` |
| ¿Con qué receta y qué timing se mueve? | `transitions-dev` (+ `transitions-polish` para ajustar lo existente) |
| ¿Cómo se implementa en Flet sin romper tokens? | `senior-flet-architect` |
| ¿Cómo se implementa en Avalonia sin pelearse con XAML? | `avalonia` |
| ¿Qué principios y checklist aplico (estados, a11y, tokens)? | `ui-ux-pro-max` (principios + índice offline) |

Precedencia cuando chocan: requisito del brief → accesibilidad → restricción real del stack → dirección de arte → escala de valores. Un valor de escala que rompe un token existente de `ui/tokens.py` se descarta, no se añade.

De `frontend-design` se toma el criterio y su lista de *tells* de diseño generado; su parte de CSS y hero de landing no aplica a una herramienta de escritorio. De `refactoring-ui` se toman las escalas y la jerarquía por peso/color; sus valores en px/rem se aterrizan en tokens.

## Regla 0 — nunca empezar por el control

El error que cierra el diseño es abrir la pantalla pensando "¿qué control de Flet uso?". Antes de nombrar un control, resuelve en abstracto:

1. ¿Qué decide el usuario aquí y en cuántos segundos?
2. ¿Qué información es primaria, secundaria y accionable?
3. ¿Qué pasa con 1 elemento, con 10, con 5 000 y con 0?
4. ¿Qué estados existen: vacío, cargando, error, parcial, éxito, sin permiso?

Solo entonces se elige control. Si la respuesta a (1) no existe, el problema no es visual y ninguna referencia lo arregla.

## Protocolo obligatorio

1. **Eje.** Elegir los 2–3 ejes que el problema toca **de verdad**: los que, si no se tocan, la pantalla sigue fallando (ver tabla de abajo). Un eje que no cambia ninguna decisión no es eje. Una pantalla no se "rediseña en general".
2. **Fuente.** Consultar al menos dos fuentes que cubran **ejes distintos entre sí** (no dos fuentes del mismo eje). En *movimiento*, la fuente es la receta de transitions.dev + los valores de Motion.dev.
3. **Ver.** Si la fuente es solo JavaScript, **abrirla con `refshot.py`** (abajo). Citar una página JS sin haberla visto es inventar.
4. **Extraer.** Aplicar la tabla *Qué extraer de cada fuente*: se copia la decisión o la receta, nunca el layout completo.
5. **Coste.** Clasificar el aterrizaje en el stack: **A** portable (el motor interpola solo), **B** repintado por frame, **C** requiere shader/`CustomPainter` (detalle en *Coste de aterrizaje*).
6. **Ficha.** Rellenar una ficha por elemento adoptado. Sin ficha no se implementa.
7. **Cita.** Formato fijo: `fuente (url) · eje · qué se adopta · qué se descarta`. Va en el mensaje o PR y en la ficha. Sin cita fue intuición, y se declara como tal.

## Ejes de análisis

| Eje | Pregunta que responde | Dónde mirar |
|---|---|---|
| jerarquía | ¿Qué se ve primero, segundo y tercero? | Refactoring UI, Material/Carbon, producto real |
| densidad | ¿Cuánta información cabe sin fatigar? ¿Escala 8pt? | Ant Design, Carbon 2x Grid, Atlassian |
| tipografía | ¿Escala, pesos, medida de línea, números tabulares? | Practical Typography, Type Scale, Primer |
| color | ¿Cuántos colores? ¿Tinte sobre negro? | Radix Colors, WebAIM, Refactoring UI |
| estados | vacío, carga, error, parcial, éxito, deshabilitado | NN/g, Inclusive Components, UI Patterns |
| flujo | ¿Dónde estoy, cómo vuelvo, qué es irreversible? | NN/g, UI Patterns, GNOME/Apple HIG |
| copy | ¿El texto dice qué pasa y qué hacer? | NN/g, Refactoring UI, frontend-design |
| a11y | foco, teclado, tamaño de objetivo, contraste | Inclusive Components, WebAIM |
| movimiento | qué se mueve, por qué y cuánto | transitions.dev (recetas), Motion.dev (valores) |

Los nombres de la columna *Eje* son los que se usan en la ficha. Primero la tarea, luego el eje; el eje ordena la búsqueda, no la inventa.

## Cómo ver una referencia

Toda página con datos reales en JS (Material 3, Apple HIG, Aceternity, Mobbin) devuelve un cascarón vacío a un `fetch` normal. Tres vías, en orden de preferencia:

| Vía | Comando | Cuándo |
|---|---|---|
| Headless local (sí ve) | `~/.agents/skills/design-references/.venv/bin/python ~/.agents/skills/design-references/scripts/refshot.py <url> [--full] [--text] [--selector "<css>"]` | Referencias visuales. Devuelve PNG + texto visible con `--text`. Chromium ya instalado (no editar `.venv`) |
| Firecrawl | `firecrawl_scrape` con `formats: ["screenshot"]` + `screenshotOptions` | Cuando no haya navegador local o la página bloquee el headless |
| Solo texto | `firecrawl_scrape` (`markdown`) o `webfetch` | Documentación y artículos; no para juzgar estética |

El PNG se lee como imagen: eso es lo que permite decir "esta tabla usa filas de 56 px y jerarquía por peso, no por color" en vez de describir un párrafo.

El script funciona desde cualquier agente con shell: rutas absolutas, sin `DISPLAY`, sin MCP, concurrente. Si la URL responde 4xx/5xx **no** genera captura y sale con código 2, para no confundir una página de error con una referencia. Si el agente no interpreta imágenes, usar `--text`; si el sandbox bloquea red, caer a Firecrawl.

Reglas de uso: capturar con `--wait-for` o `--wait` si la página hidrata tarde; `--selector` para aislar el componente que interesa; `--mobile` solo si el producto es móvil. No usar captura como sustituto de leer: primero la captura para el *cómo se ve*, después el texto para el *por qué*.

## Catálogo verificado (2026-11-21)

`T` = texto legible por `fetch` · `J` = solo JS, requiere `refshot.py` · `C` = galería de capturas.

El catálogo es un punto de partida, no un inventario cerrado: las librerías publican piezas nuevas. Para algo concreto, entra a `/components`, `/blocks` o `/changelog` de la fuente y verifica que existe antes de citarla; no asumas que esta lista está al día.

### Prácticas y patrones

| Fuente | URL | Qué extraer | Tipo |
|---|---|---|---|
| NN/g — heurísticas | `nngroup.com/articles/ten-usability-heuristics/` | marco para revisar una pantalla existente | T |
| NN/g — artículos | `nngroup.com/articles/` | carga percibida, formularios, navegación, estados | T |
| UI Patterns | `ui-patterns.com/patterns` | 170 patrones concretos: filtros, wizard, empty state | T |
| Laws of UX | `lawsofux.com/<ley>/` | justificar densidad y número de opciones | T |
| Refactoring UI | `refactoringui.com` | jerarquía, color, espaciado, profundidad | T |
| Inclusive Components | `inclusive-components.design/<componente>/` | teclado, foco, estados por componente | T |
| Practical Typography | `practicaltypography.com` | escala, medida de línea, énfasis sin negritas | T |
| Type Scale | `type-scale.com` | escala tipográfica concreta, no a ojo | T |
| WebAIM | `webaim.org/resources/contrastchecker/` | verificar contraste antes de aprobar un color | T |

### Sistemas de diseño (reglas, no estética)

| Fuente | URL | Qué extraer | Tipo |
|---|---|---|---|
| Carbon 2x Grid | `carbondesignsystem.com/elements/2x-grid/overview/` | rejilla, espaciado, alineación | T |
| Ant Design — spec | `ant.design/docs/spec/introduce` | densidad para tablas y datos | T |
| Atlassian Foundations | `atlassian.design/foundations` | espacio, elevación, tipografía de producto | T |
| Polaris — layout | `polaris.shopify.com/design/layout` | jerarquía de página | T |
| Radix Colors | `radix-ui.com/colors` | escalas semánticas para tema oscuro | T |
| Primer — type scale | `primer.style/foundations/type-scale` | escala por rol | T |
| GNOME HIG | `developer.gnome.org/hig/` | atajos, ventanas, diálogos de escritorio | T |
| Apple HIG | `developer.apple.com/design/human-interface-guidelines/` | barra lateral, tablas, controles nativos | J |
| Material 3 | `m3.material.io` | estados, elevación, specs de componentes | J |

### Referencias de producto y galerías

| Fuente | URL | Qué extraer | Tipo |
|---|---|---|---|
| awesome-flet | `github.com/flet-dev/awesome-flet` | apps Flet publicadas y librerías: qué se ha hecho **en este stack** y cómo se ve | T |
| Mobbin · Refero | `mobbin.com`, `refero.design` | pantallas reales de apps de escritorio y móvil | C |
| Recent | `recent.design/websites` | inspiración de webs reales recientes: el *cómo se ve* | C |
| Godly | `godly.website` | dirección de arte y composición | C |
| shadcn/ui | `ui.shadcn.com` | anatomía de componentes y *owned code* (referencia de componentes) | T |
| Aceternity UI | `ui.aceternity.com` | micro-interacciones y piezas sueltas (landing) | C |
| React Bits | `reactbits.dev` | piezas y texto animado | C |
| Skiper UI | `skiper-ui.com` | micro-interacciones sueltas | C |
| Code and Chill | `codeandchill.store` | componentes y plantillas **HTML/CSS/JS vanilla**: lo más portable | C |
| ascii-reveal | `github.com/quanhoangindex/ascii-reveal` | reveal por rejilla de caracteres sobre canvas | C |

De las galerías se extrae **una** lección por consulta, nunca un layout completo: son landings, no herramientas de trabajo. Material 3 y Apple HIG se ven con `refshot.py`, no se citan de memoria.

### Movimiento: transitions.dev y Motion.dev

`transitions.dev` no es otra galería: es una **librería de 35+ transiciones con receta** (CSS/React/TS, selectores `t-*`, custom properties, guard de `prefers-reduced-motion`) más una skill empaquetada para agentes.

| Recurso | URL | Para qué |
|---|---|---|
| Librería | `transitions.dev/library.html` | ver y comparar el efecto real (`J`, usar `refshot.py`) |
| Motion.dev | `motion.dev/docs` | API de animación (spring, stagger, scroll, layout): valores y curvas cuando transitions.dev no cubre el caso |
| Reglas de decisión | `skills/transitions-dev/SKILL.md` en `github.com/Jakubantalik/transitions.dev` | qué transición toca según elemento + verbo, sin adivinar |
| Skill instalable | `npx skills add Jakubantalik/transitions.dev -s '*' -g` | **ya instalada** en `~/.agents/skills/transitions-dev` y `transitions-polish` (symlink global a todos los agentes). Comandos: `transitions reveal`, `review`, `apply`, `refine`, `polish` |
| Licencia | repo `LICENSE` | uso personal y comercial libre; prohibido repackaging como librería competidora |

Cómo se usa en la práctica:

1. **Elemento + verbo primero.** "Un modal" no es una transición; "un panel que crece desde su botón" (menu-dropdown) sí. La decisión la dan las *Decision rules* de `~/.agents/skills/transitions-dev/SKILL.md` (elemento+verbo → receta), o el comando `transitions apply`. No inventes duraciones.
2. **Una receta, adaptada a los selectores reales.** No se copia el markup de demo; se copia la curva, la duración y qué propiedades se mueven.
3. **Ver antes de adoptar.** `refshot.py https://transitions.dev/studio.html?lib=<slug>` o la tarjeta de `/library.html`; comparar con lo que ya existe en el producto.
4. **Revisar movimiento existente** antes de añadir: `transitions review` (solo lectura) lista transiciones ad-hoc, duraciones hardcodeadas y keyframes sueltos, y propone dónde encaja una receta.

Aterrizaje por stack — la misma receta no cuesta lo mismo en cada uno:

- **Web, Tauri o cualquier WebView.** Es su hábitat: se pega el CSS tal cual, se cambian selectores y tokens. Blur, 3D y partículas existen. Tier A casi literal.
- **Avalonia (XAML/C#).** Portables: opacidad, traslación, escala, rotación, color y tamaño vía `Transitions` (`DoubleTransition`, `BrushTransition`) o `Animation`/`Easing`/`KeyFrame` con `RenderTransform`. El *blur* (`BlurEffect`) no interpola bien → se sustituye por opacidad o se queda en code-behind; el 3D y las partículas no tienen equivalente directo. El stagger se hace con `Animation.Delay` por índice.
- **Flet (Python/Flutter).** Lo más restrictivo: la mitad de la librería cae a Tier B/C. Detalle abajo.

| Receta | Tier Flet | Cómo se traduce |
|---|---|---|
| Menu dropdown, modal, panel reveal, card resize, page side-by-side, accordion, toast, tooltip, tabs sliding | A | `ft.Animation` + `AnimatedSwitcher`/`Container.animate_*`; origen y curva se copian, la opacidad y el offset se declaran |
| Icon swap, text states swap, texts reveal, skeleton reveal, success check, toggle, checkbox | A/B | cross-fade con `AnimatedSwitcher`; el *blur* y el `stroke-draw` no existen → sustituir por opacidad/escala y aceptar que se pierde detalle |
| Shimmer text, thinking states, streaming text, matrix loader | B | bucle con `ft.canvas` o texto recortado; máximo one-shot, nunca en listas |
| Card hover tilt, 3D glare, confetti/partículas, like button burst, physics drag & drop | C | descartar o aproximar con Tier A (elevación + escala). Flet no expone `CustomPainter`/shader |
| Number pop-in, spinning counter, text morph | C | requieren animar por dígito/carácter: o se simplifica a un solo `AnimatedSwitcher`, o no se hace |

Índice de animaciones por intención (el detalle está en `~/.agents/skills/transitions-dev/`, archivos `<NN>-<slug>.md`):

| Intención (elemento + verbo) | Receta | Tier Flet |
|---|---|---|
| algo que abre desde su disparador | `menu-dropdown` | A |
| diálogo centrado que aparece | `modal` | A |
| panel que se despliega desde un botón | `panel-reveal` | A/B |
| bloque que crece/encoge (disclosure) | `accordion` | A |
| aviso temporal que sube | `toast` | A |
| pista sobre un disparador | `tooltip` | A |
| control segmentado con pill que se mueve | `tabs-sliding` | A |
| texto que cambia en el mismo hueco | `text-states-swap` | A/B |
| confirmación tras una acción | `success-check` | A/B |
| forma de carga mientras llega el dato | `skeleton-reveal` | A/B |
| error de validación | `error-state-shake` | A/B |
| contador que gira hasta el número | `spinning-counter` | C |
| tarjeta con inclinación al hover | `card-tilt` | C |

Regla: `Motion.dev` y `transitions.dev` dan **valores** (duración, curva, distancia, stagger); los decide el sistema de tokens del proyecto — `ui/tokens.py` en Flet, `Theme`/`Resources.axaml` (o estilo global) en Avalonia, custom properties en web. Un tiempo que no exista en la escala se propone como token nuevo con justificación (nombre, valor, uso), no se escribe inline. Y ningún efecto entra si no hay versión estática correcta: el estado final se ve bien sin animación.

Uso en proyectos: la skill vive en `~/.agents/skills/`, así que no se copia a cada repo. Cuando un proyecto la necesite versionada (CI, onboarding), se instala con el comando de arriba; lo que **no** se hace es vendorizar la librería de transiciones en el repo — se copian solo las recetas que ese producto usa, con su comentario de licencia.

### Herramientas (producen assets, no decisiones)

| Herramienta | URL | Para qué |
|---|---|---|
| Spline | `spline.design` | 3D e ilustraciones interactivas |

## Qué extraer de cada fuente

La fuente da una **decisión**, no un layout. Según el tipo:

| Tipo de fuente | Se copia | No se copia | Aterrizaje |
|---|---|---|---|
| Galería de producto (Mobbin, Refero, Recent) | estructura de tarea, orden de la información, cómo resuelve un estado | el layout completo, paleta, marca | ficha → control + token |
| Librería de piezas (Aceternity, React Bits, Skiper, Code and Chill) | **una** micro-interacción o la anatomía de un componente | el hero, el marketing, el stack React | receta + Tier |
| Sistema de diseño (Carbon, Ant, HIG, Material, Polaris, Primer) | la regla: estados, elevación, espaciado, qué no hacer | el tema visual, los componentes concretos | token + patrón |
| Guía de prácticas (NN/g, UI Patterns, Inclusive) | el patrón y su motivo | — | control + copy |
| transitions.dev | curva, duración, propiedades que se mueven | el markup de demo | receta + `MOTION_*` |
| Motion.dev | valores spring/stagger/scroll | la API web | `MOTION_*` |

## Mapa de controles

Antes de dibujar un control, mira cómo lo resolvió alguien con más contexto. Qué observar y dónde:

| Control | Qué observar | Dónde mirar |
|---|---|---|
| Lista / tabla de datos | altura de fila, alineación numérica (tabular), jerarquía por peso, acciones por fila, selección, vacío, 5 000 filas | Ant Design, Primer, Carbon |
| Formulario | label visible (no placeholder), error junto al campo, validación, disabled, texto de ayuda | Inclusive Components, ui-ux-pro-max |
| Modal / diálogo | foco atrapado, Esc, acción primaria vs destructiva, scroll interno | Apple HIG, GNOME HIG, Inclusive Components |
| Menú / contextual | jerarquía, atajos, estados, submenús | GNOME HIG, Ant Design |
| Navegación lateral (rail o sidebar) | colapso, jerarquía, búsqueda, estado activo | Polaris, GNOME HIG |
| Empty state | acción clara, copy, ilustración opcional | UI Patterns, frontend-design |
| Toast / aviso | duración, dismiss, no bloqueante, accesible | Material 3, Inclusive Components |
| Tabs / segmentado | estado activo, teclado, overflow | Material 3, Ant Design |
| Wizard / stepper | progreso, volver, paso irreversible | UI Patterns |
| Charts | leyenda, tooltip, color accesible, no depender del color | Carbon, Ant Design, ui-ux-pro-max |
| Búsqueda / filtros | debounce, estado vacío, chips, persistencia | NN/g, UI Patterns |

## Coste de aterrizaje (Tier A/B/C)

El renderer manda. En Flet cada frame se arma en Python y viaja como patch al motor Flutter.

- **Tier A — portable.** El motor interpola solo: `ft.Animation`, `AnimatedSwitcher`, hover/press, gradientes, sombras, `ExpansionPanel`, `Transform` con target fijo. 1 patch por cambio de estado. Aquí vive la mayor parte de la mejora real.
- **Tier B — repintado.** Cambia la forma del árbol por frame: `ft.canvas`, scramble de texto, waveform. Presupuesto ≤ 4 patches/s y solo *one-shot*. En listas, prohibido.
- **Tier C — necesita `CustomPainter`/shader.** Partículas, mesh animado, tilt con física, blur por frame. Flet no lo expone: descartar, aproximar con Tier A, o WebView aislado asumiendo el coste.

## Ficha de patrón

Una ficha por elemento adoptado. Plantilla:

```md
### <nombre del patrón>
- Eje: <jerarquía | densidad | tipografía | color | estados | flujo | copy | a11y | movimiento>
- Problema: <qué falla hoy, observable>
- Referencia: <url> · <visto con captura / leído> · <qué resuelve>
- Decisión: <qué se adopta, en una frase>
- Estados cubiertos: <vacío / carga / error / parcial / éxito / deshabilitado>
- Escala: <1 / 10 / 5 000 / 0>
- Aterrizaje: <control o helper existente> · Tier A|B|C
- Tokens: <MOTION_* / color / medida, o el nuevo con justificación>
- Descartado: <qué no se copia y por qué>
- Verificación: <qué se mira a ojo y con qué medición>
```

Ejemplo relleno (nivel de detalle esperado):

```md
### Tabla de tareas (densidad + estados)
- Eje: densidad · estados
- Problema: filas de 72 px con 3 acciones visibles; sin estado vacío ni de carga.
- Referencia: ant.design/docs/spec/introduce (leído) · fila de 40 px, acciones en hover, números tabulares; mobbin (captura) · empty state con CTA.
- Decisión: fila 40 px, jerarquía por peso, acciones en hover + menú contextual, empty state con "Crear tarea".
- Estados cubiertos: vacío (CTA), carga (skeleton 5 filas), error (reintento), parcial (dato faltante marcado), éxito (toast no bloqueante), deshabilitado (fila bloqueada).
- Escala: 1 / 10 / 5 000 / 0.
- Aterrizaje: lista con filas de altura fija · Tier A.
- Tokens: `SPACE_2`, `TEXT_MUTED`, `MOTION_FAST` (hover).
- Descartado: sombra por fila (ruido), zebra (no aporta en tema oscuro).
- Verificación: captura a 1 y 5 000 filas; contraste de `TEXT_MUTED` ≥ 4.5:1.
```

## Revisión de una UI existente

Cuando el encargo es "revisa esto" en vez de "haz esto":

1. **Captura primero.** `refshot.py` de la pantalla real (o `computer-use-linux` con la app abierta). Revisar de memoria produce hallazgos genéricos.
2. **Pasar las 10 heurísticas de NN/g** y anotar solo lo que rompe alguna.
3. **Probar los estados**: 0 elementos, 5 000, sin red, sin sesión, dato parcial. La mitad de los hallazgos de UX viven aquí.
4. **Clasificar el hallazgo**, no la pantalla: `bloquea` (impide la tarea), `confunde` (duda), `pule` (estética).
5. **Una ficha por hallazgo** con evidencia (captura o `ruta:línea`), no una lista de opiniones.

## Base offline: `ui-ux-pro-max`

Skill instalada en `~/.agents/skills/ui-ux-pro-max/`. No sustituye a las fuentes, pero responde rápido sin red:

```bash
cd ~/.agents/skills/ui-ux-pro-max
python scripts/search.py "dense library list dark desktop" --domain style -n 2
python scripts/search.py "empty state loading error" --domain ux -n 5
python scripts/search.py "list row density" --stack flutter -n 3
```

Contiene estilos (con `design-system` para generar tokens), 192 paletas por producto, 74 parejas tipográficas, 119 guías de UX, 105 iconos, presets de movimiento y columnas por stack (incluido `flutter`). Es también la fuente de los principios y el checklist; esta skill no los duplica.

Advertencias medidas: la búsqueda es BM25 y **falla con consultas vagas** (`"empty state"` devolvió "Active State" y "Deep Linking"); usar 2–3 términos concretos y leer antes de citar. La salida está orientada a web/Tailwind: los snippets CSS y las variables `--x` no aplican a Flet, se traducen a tokens de `ui/tokens.py`. Es un índice, no un oráculo.

## Checklist

- [ ] Se entiende qué hacer en < 5 s sin leer todo.
- [ ] Estado vacío, de carga y de error, con acción.
- [ ] Funciona con teclado y con el rail colapsado.
- [ ] Contraste de texto ≥ 4.5:1 sobre el fondo real del token.
- [ ] Escala tipográfica y espaciados salen de tokens, no de valores nuevos.
- [ ] Con 5 000 elementos no hay repintado por frame ni un control por fila visible.
- [ ] El estado final se ve bien sin animación.
- [ ] Curvas y duraciones salen de `MOTION_*`; hay forma de desactivar el movimiento.
- [ ] Cada decisión tiene cita, captura o `ruta:línea`.

## Errores típicos

1. Diseñar desde la estética de una landing en vez de desde la tarea.
2. Citar una fuente JS sin haberla abierto.
3. Consultar una sola fuente y llamarlo "referencia".
4. Copiar el layout entero en vez de la decisión.
5. Resolver jerarquía con más color en vez de con espacio y peso.
6. Añadir un token nuevo por pantalla.
7. Declarar Tier C a mitad de implementación en vez de al principio.
8. Encargar movimiento a una receta web (blur, 3D, partículas) sin clasificar antes su Tier en el stack real.
