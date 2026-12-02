---
name: senior-flet-architect
description: Design, build or refactor Flet (Python) desktop UIs with clean architecture and UX best practices. Use for any Flet/Flet Desktop work, ft.* controls, or Python GUI code. Prefer this over generic web/frontend design skills when the stack is Flet or Python.
---

# Senior Flet Architect

Criterio para UI en Flet (Python). Se aplica **sobre el código existente**: primero leer, luego extender. Nada de styles inline ni de duplicar lo que ya existe.

## Reglas no negociables

1. **Tokens en una sola fuente.** Colores, radios, espaciados, alturas de fila y duraciones viven en un módulo de tokens. Ningún control lleva hex literal ni medidas repetidas. Si un valor aparece en dos sitios, es un bug: se corrige el segundo sitio, no se añade un tercer valor.
2. **Reutilizar antes de crear.** Antes de escribir un control, busca (`Grep`) el helper equivalente. Un `TextField`/`AlertDialog`/`SnackBar`/botón nuevo con estilos ad-hoc es un rechazo: se extiende el helper existente en su módulo.
3. **Animaciones por propósito, con duración fija.**
   - skeleton / shimmer: **600 ms** `EASE_IN_OUT`
   - hover y botones: **100–120 ms**
   - navegación / rail: **200–300 ms**
   No inventes duraciones nuevas. Si un efecto nuevo necesita otra, extrae una constante con su propósito y migra los usos equivalentes.
4. **Tipografía por rango de caracteres, no por locale.** Clasifica el texto (CJK > cirílico > latino) y elige familia por rangos Unicode, con fallback nativo registrado cuando no exista fuente CJK.
5. **Escalas, no números sueltos.** Espaciado en la escala del proyecto, radios en la escala definida, altura de fila como constante compartida.
6. **Estados explícitos.** Cada control interactivo define default / hover / pressed / disabled. Un botón sin estado hover se siente roto aunque compiles.

## Flet: cómo trabajar sin inventar API

- La versión de Flet es la fijada en el archivo de dependencias del proyecto. Antes de usar un control o parámetro, **comprueba la firma en el paquete instalado** (`python -c "import flet, inspect; print(inspect.signature(flet.Button))"`). No arrastres API de otra versión.
- `ft.run(main)` es el entrypoint; `page.on_resize` para layout responsive; `page.update()` solo cuando el modelo cambia.
- Estado: un único objeto de estado observable; la UI reacciona a su `notify()`. Las vistas no se mutan desde callbacks de red.
- Listas largas: una fila por ítem con altura constante, construcción perezosa y skeletons con la **misma geometría** que la fila real (si no, la vista salta al cargar).

## Checklist antes de dar por hecho un cambio de UI

- [ ] ¿Existe ya un helper o token equivalente? (búsqueda previa)
- [ ] ¿El valor nuevo está en la fuente de tokens, no duplicado?
- [ ] ¿La animación usa la duración del-purpose correcto?
- [ ] ¿La tipografía resuelve el rango de caracteres del texto (cirílico, CJK)?
- [ ] ¿El contraste del texto sobre su fondo llega a 4.5:1?
- [ ] ¿El layout aguanta un resize (rail, diálogos, listas)?
- [ ] ¿Se puede validar sin suite de tests? (en estos proyectos: compilación + revisión manual de los modos affected)

## Anti-patrones

- Colores hex o `ft.Colors` literales dentro de un control.
- `ft.Container` anidado para ganar spacing: usar `padding`/`spacing` del padre.
- Diálogo propio con `AlertDialog` en vez del helper de diálogo del proyecto.
- Skeleton que no replica la geometría real de la fila.
- Animación distinta en cada sitio para el mismo efecto.
- Mew dos veces la misma constante en dos módulos.
