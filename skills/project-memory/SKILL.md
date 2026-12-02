---
name: project-memory
description: Convención y flujo de la memoria por proyecto en el vault de Obsidian (notas, frontmatter, wikilinks, notas de sesión). Úsala al registrar o consultar la memoria de un proyecto, al abrir o cerrar una sesión de trabajo o al enlazar notas temáticas desde una sesión.
---

# Memoria de proyecto (Obsidian)

La memoria vive **fuera del repositorio**, en `~/Documentos/Obsidian Vault/Proyectos/<Proyecto>/`. El código y su configuración son la fuente de verdad del comportamiento; estas notas conservan contexto, decisiones y conocimiento que no cabe en el código.

## Resolver el proyecto

- `<Proyecto>` es el nombre del directorio raíz del repo: `basename "$(git rev-parse --show-toplevel)"`. Si no hay git, el nombre del directorio de trabajo.
- Regla dura: **solo esa carpeta**. No leas ni escribas en otros proyectos del vault.
- Si la carpeta no existe, créala con la estructura de arranque antes de registrar nada. Si el repo ya tiene su propia documentación, la memoria la enlaza, no la copia.

## Fuente de verdad

- El repo manda. `docs/`, `README.md`, `ARCHITECTURE.md` y los archivos de configuración describen el comportamiento actual.
- El vault guarda lo que no cabe en el repo: decisiones con fecha y motivo, pendientes, sesiones, conocimiento operativo, reutilizables y notas de herramientas.
- Si un tema ya está documentado en el repo, **enlaza el archivo** (`docs/convenciones.md`); no lo dupliques en una nota.

## Al empezar una tarea

1. Lee `Inicio.md` (índice y límites de uso) y `Pendientes/README.md`.
2. Abre `Wiki/`, `Decisiones/`, `Reutilizables/` o `Herramientas/` según el tema de la tarea.
3. No copies el contenido de una nota al chat: enlázalo.

## Durante y al cerrar cualquier trabajo

- La memoria temática forma parte del trabajo, no es exclusiva de las sesiones. Si el trabajo produce una decisión, idea, pendiente/bug, conocimiento estable, reusable o información de herramientas, actualiza o crea la nota de su categoría y enlázala desde la sesión cuando corresponda.
- Aplica esto aunque la tarea sea puntual, no se haya llamado «sesión» o el agente sea Cline, Pi, Codex, OpenCode, Claude Code u otro. Usa esta skill y `AGENTS.md` como entrada común; no dependas de recordar contexto conversacional anterior.
- Antes de crear, busca una nota existente para actualizarla y evitar duplicados. Mantén cada hecho en su fuente temática; la sesión resume el resultado y enlaza.
- Al finalizar, revisa si hay una categoría afectada y registra lo pertinente antes de dar el trabajo por cerrado. Si no quedó conocimiento que valga conservar, no crees una nota.

## Mapa de secciones

| Sección | Qué va allí |
|---|---|
| `Wiki/` | Conocimiento estable que no está en el repo: entorno, operación, versiones y discrepancias |
| `Ideas/` | Propuestas que aún **no** son compromisos |
| `Decisiones/` | Elecciones tomadas y su motivo (una nota por decisión, con fecha) |
| `Pendientes/` | Asuntos confirmados o por priorizar |
| `Reutilizables/` | Módulos, funciones, clases y snippets reutilizables |
| `Herramientas/` | Skills y MCPs por agente: propósito, agente compatible, uso y ruta de configuración. **Nunca credenciales** |
| `Sesiones/` | Una nota por sesión significativa, en orden cronológico |
| `Fuentes heredadas/` | Material original preservado sin reescribir |

Crea una sección solo cuando tenga contenido. No hace falta crear las siete carpetas el primer día.

## Formato de nota

```markdown
---
tipo: wiki | idea | decision | pendiente | reutilizable | herramienta | sesion | indice
proyecto: <Proyecto>
creado: 2026-10-22
tags: [<proyecto-en-minusculas>, <tema>]
---
# Título

Una idea por nota, en una frase, arriba.
```

- Frontmatter siempre con `tipo`, `proyecto`, `creado` y `tags`.
- Enlaces internos con wikilinks: `[[Wiki/Arquitectura|Arquitectura]]`. Desde la raíz del vault: `[[Proyectos/<Proyecto>/Inicio|<Proyecto>]]`.
- Fecha y hora en **hora local de Bogotá** (UTC-5). El sistema ya está en ese huso.
- Título en el idioma de la nota; el código y los nombres de símbolo van en su idioma original.

## Nota de sesión

Una por sesión significativa. Plantilla:

```markdown
---
tipo: sesion
proyecto: <Proyecto>
creado: 2026-10-22
tags: [<proyecto-en-minusculas>, sesion]
---
# Sesión — <objetivo en una frase>

- **Fecha y hora:** 2026-10-22 01:10 (Bogotá)
- **Objetivo:** <qué se iba a hacer>
- **Versión documentada:** <versión tomada de README.md y CHANGELOG.md>
- **Entorno:** <agente usado, herramientas relevantes>
- **Resultado:** <qué quedó hecho>
- **Pendientes:** <qué quedó abierto>
- **Notas relacionadas:** <wikilinks a las notas temáticas actualizadas>
```

Reglas de la sesión:

- La sesión **enlaza** el conocimiento temático; no lo duplica.
- La versión documentada se toma de `README.md` y `CHANGELOG.md`. Si discrepan de otra fuente, **registra la discrepancia** y no la resuelvas por inferencia. Si el repo no versiona, indícalo.
- Si la sesión no cambió nada significativo, no crees nota.
- Una nota de sesión no reemplaza las actualizaciones temáticas que correspondan; registra el conocimiento aunque no haga falta crear sesión.

## Arranque de un proyecto nuevo

```
Proyectos/<Proyecto>/
├── Inicio.md
├── Pendientes/README.md
├── Sesiones/README.md
└── Wiki/README.md
```

`Inicio.md` mínimo:

```markdown
---
tipo: indice
proyecto: <Proyecto>
creado: <fecha>
tags: [<proyecto-en-minusculas>, memoria, inicio]
---
# <Proyecto> — memoria del proyecto

Memoria de trabajo de <Proyecto>. Vive en este vault y cubre únicamente este proyecto. El código y sus archivos de configuración son la fuente de verdad del comportamiento actual.

## Fuentes de verdad en el repo

- `<ruta en el repo>` — <qué cubre>

## Secciones

- [[Pendientes/README|Pendientes]]
- [[Sesiones/README|Sesiones]]
- [[Wiki/README|Wiki]]

## Límites y uso

- Buscar y registrar conocimiento solo en esta carpeta.
- No guardar secretos, tokens, cookies ni credenciales.
- Enlazar el repo; no duplicar su documentación.
```

## Qué no se guarda

- Secretos, tokens, cookies, credenciales ni valores de configuración sensibles. En `Herramientas/` se registra propósito, agente compatible, uso y ruta de configuración.
- Código copiado desde el repo: se referencia el archivo y la línea (`ruta:línea`).
- Detalles triviales de una sesión que no dejan una decisión, un bug, una idea o un reusable.
