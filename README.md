# agents-config

Configuración versionada de los agentes (skills, instrucciones, MCPs) para que sea igual en todas las máquinas.

## Estructura

- `agents/`: `AGENTS.md` (global), `AGENTS.local.md` (modelos locales), `mcp.json`, `.skill-lock.json` (origen de cada skill), `melomaniac/AGENTS.md` (AGENTS de proyecto, local e ignorado en su repo).
- `skills/`: skills de `~/.agents/skills/`. Algunas vienen de repos externos (ver `.skill-lock.json`); otras son personalizaciones propias.
- `opencode/`: configuración de OpenCode. Las API keys NO están aquí: `opencode.json` solo referencia variables de entorno (`{env:...}`).

## Secretos

Nunca se versionan keys ni tokens. Cada máquina define sus variables de entorno (p. ej. `TOKENHARBOR_API_KEY`, `OPENROUTER_API_KEY`). Si una key aparece en un commit, se revoca y se regenera.

## Skills de marketplace

- Las skills con origen en GitHub están registradas en `agents/.skill-lock.json`. Se reinstalan con `npx skills add <repo> --skill <nombre> -a cline -g`, así que en otra máquina no hace falta copiarlas.
- Las skills propias (sin origen) sí se versionan completas en `skills/`.
- Los plugins de Claude Code (marketplaces) no están aquí; viven en `~/.claude/settings.json` (`enabledPlugins`, `extraKnownMarketplaces`), que todavía no se versiona.

## Comandos

- `scripts/check-new.sh`: avisa si hay skills nuevas sin registrar. No copia nada.
- `scripts/sync.sh`: muestra el diff. Con `-m "mensaje"` copia, commitea y hace push.

## Pendiente

- Rutas de Antigravity y Claude Code en Windows (aún sin revisar).
- `~/.claude/settings.json` y `~/.codex` no están incluidos todavía.
- `mcp.json` contiene `hypruse` con ruta absoluta de Linux: excluir en Windows.
