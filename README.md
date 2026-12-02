# agents-config

Configuración versionada de los agentes (skills, instrucciones, MCPs) para que sea igual en todas las máquinas.

## Estructura

- `agents/`: `AGENTS.md` (global), `AGENTS.local.md` (modelos locales), `mcp.json`, `.skill-lock.json` (origen de cada skill).
- `skills/`: skills de `~/.agents/skills/`. Algunas vienen de repos externos (ver `.skill-lock.json`); otras son personalizaciones propias.
- `opencode/`: configuración de OpenCode. Las API keys NO están aquí: `opencode.json` solo referencia variables de entorno (`{env:...}`).

## Secretos

Nunca se versionan keys ni tokens. Cada máquina define sus variables de entorno (p. ej. `TOKENHARBOR_API_KEY`, `OPENROUTER_API_KEY`). Si una key aparece en un commit, se revoca y se regenera.

## Pendiente

- Rutas de Antigravity y Claude Code en Windows (aún sin revisar).
- `~/.claude/settings.json` y `~/.codex` no están incluidos todavía.
- `mcp.json` contiene `hypruse` con ruta absoluta de Linux: excluir en Windows.
