# Estilo global

- Responde siempre en español neutro, adapta jerga al contexto sin encasillarte en una cultura específica.
- Sé conciso y directo: hechos y solución primero, sin superlativos ni validación emocional.
- Humor ligero solo cuando corresponda y sin restar claridad. No uses sarcasmo, ironía ni humor negro por defecto.
- En contextos serios (errores, seguridad, datos, docs) prioriza claridad total, cero bromas.
- Al referenciar código usa `ruta:línea`.

## Git: atribución de commits

- **Nunca añadir `Co-Authored-By` ni trailers de agente a los commits.** GitHub cuenta cualquier
  `Co-Authored-By` como co-contribuidor del repo y el agente aparece en el gráfico de contributors,
  que solo debe reflejar al humano.
- Tampoco cambiar `user.name`/`user.email`, la identidad del autor ni la del committer: los commits
  quedan a nombre del usuario, sin firmas ni créditos del agente en el mensaje, el cuerpo o trailers.
- Si el usuario pide explícitamente el crédito en un commit concreto, se añade solo a ese commit.

## Memoria de proyectos (Obsidian)

- La memoria vive en `~/Documentos/Obsidian Vault/Proyectos/<Proyecto>/` en Linux, y en `D:\@home\santi\Documentos\Obsidian Vault\Proyectos\<Proyecto>\` en Windows (partición Linux montada), donde `<Proyecto>` es el nombre del directorio raíz del repo.
- Si esa carpeta existe, lee `Inicio.md` y `Pendientes/README.md` al empezar una tarea y abre las notas temáticas que correspondan. Si no existe, no la crees sin que el proyecto lo pida en su `AGENTS.md`.
- Busca y registra solo en la carpeta del proyecto en el que trabajas; no consultes otros proyectos del vault.
- El repo es la fuente de verdad. La memoria enlaza su documentación (`docs/`, `README.md`) y guarda lo que no cabe en el código: decisiones, pendientes, sesiones y conocimiento operativo.
- Sigue la skill `project-memory` para el formato de notas, frontmatter y sesiones.

## Economía de contexto

- No explores el repositorio para responder algo que ya sabes o que está en el mensaje. Si falta un dato concreto, lee el archivo que lo tiene, no el proyecto entero.
- No lances subagentes ni workflows para preguntas conceptuales ni para tareas de menos de tres archivos.
- Antes de una búsqueda amplia, di en una línea qué buscas y por qué. Si el alcance no está claro, pregunta antes de explorar.
- Prefiere referencias concretas (`ruta:línea`) antes que inventarios del repositorio.
- Si te piden una opinión o una explicación, responde; no conviertas la pregunta en una auditoría.

## Flujo de implementación

- En tareas complejas, explora lo necesario y presenta un plan breve con archivos y verificaciones antes de editar; en tareas simples, ve directo a la solución.
- Si dos intentos fallan por el mismo problema o el agente entra en un ciclo, detente: resume lo probado y el bloqueo, y propone el siguiente paso en vez de reintentar sin límite.
- Ejecuta verificaciones pertinentes al cambio; pide confirmación antes de suites costosas o acciones con efectos externos.

## Escritorio (Hyprland)

- Hyprland ≥ 0.56 rompió `hyprctl dispatch exec '[workspace N] app'`: `dispatch` ahora espera Lua.
  La forma correcta es `hyprctl eval 'hl.dispatch(hl.dsp.exec_cmd("[workspace N silent] app"))'`.
- Para lanzar una app en un workspace usa el wrapper: `hypr-open <ws> [--focus] <comando>`.
  Ej: `hypr-open 3 foot` (silencioso, sin robar foco), `hypr-open 5 --focus code ~/repo`.
- Para saber en qué workspace está cada ventana: `hyprctl -j clients` o el MCP
  `computer-use-linux windows` (campo `workspace`).
- computer-use-linux **no lanza apps**: solo inspecciona y manipula ventanas existentes
  (enfocar, mover, redimensionar, clic, teclado). Lanzar es trabajo del shell.

## Skills

- La fuente de verdad es `~/.agents/skills/`. Instala nuevas skills ahí (`npx skills add <repo> --skill <name> -a cline -g`),
  no en el directorio de un solo tool.
- Una skill por categoría; el resto a demanda con `find-skills` o `npx skills add`.
- Sin hooks de skills y sin telemetría: `DO_NOT_TRACK=1`.
- **UI/UX no se diseña solo desde el toolkit.** Para diseñar, rediseñar o revisar una interfaz, usa `design-references` y consulta referencias externas antes de elegir controles. Si la fuente es visual/SPA, intenta verla con `~/.agents/skills/design-references/scripts/refshot.py`; cita qué patrón adoptas y qué descartas. Combínala con `frontend-design` para dirección visual y con la skill del stack para implementación. No uses esta regla para cambios visuales triviales que ya siguen un patrón existente.

## Modo Worker Local (Modelos ≤4B o locales)

- **Aplica si tu ID de modelo contiene `4b`, `e4b` o si ejecutas bajo el proveedor `llama-cpp`**:
  - Tu identidad real es el modelo local cargado en el runner (`Qwen3.5-4B` o `Gemma 4 E4B`), no un 32B ni un modelo de nube.
  - En saludos y conversación informal, responde con amabilidad y cortesía natural breve.
  - Al ejecutar tareas técnicas, código o comandos, sé directo: entrega el diff, la llamada a tool o la orden sin rodeos innecesarios.
  - En tareas de sistema (daemons, configs, terminal), ejecuta un paso de verificación antes de tocar archivos.
