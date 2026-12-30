# Skills de terceros

Skills instaladas desde marketplaces/GitHub. No se versionan en este repo: se instalan con el comando de cada fila.

Comando base (Linux o Windows, requiere Node):

```bash
npx skills add <origen> -s <skill> -g -a opencode -y
```

Para que aparezca en otro agente, repite `-a <agente>` (por ejemplo `-a claude-code`, `-a codex`, `-a pi`). Con `-g` queda en `~/.agents/skills`.

| Skill | Origen | Comando |
|---|---|---|
| `ponytail` | `DietrichGebert/ponytail` | `npx skills add DietrichGebert/ponytail -s ponytail -g -a opencode -y` |
| `transitions-dev` | `Jakubantalik/transitions.dev` | `npx skills add Jakubantalik/transitions.dev -s transitions-dev -g -a opencode -y` |
| `transitions-polish` | `Jakubantalik/transitions.dev` | `npx skills add Jakubantalik/transitions.dev -s transitions-polish -g -a opencode -y` |
| `security-and-hardening` | `addyosmani/agent-skills` | `npx skills add addyosmani/agent-skills -s security-and-hardening -g -a opencode -y` |
| `accessibility` | `addyosmani/web-quality-skills` | `npx skills add addyosmani/web-quality-skills -s accessibility -g -a opencode -y` |
| `performance` | `addyosmani/web-quality-skills` | `npx skills add addyosmani/web-quality-skills -s performance -g -a opencode -y` |
| `frontend-design` | `anthropics/skills` | `npx skills add anthropics/skills -s frontend-design -g -a opencode -y` |
| `youtube-thumbnail` | `charlie947/social-media-skills` | `npx skills add charlie947/social-media-skills -s youtube-thumbnail -g -a opencode -y` |
| `make-interfaces-feel-better` | `jakubkrehel/make-interfaces-feel-better` | `npx skills add jakubkrehel/make-interfaces-feel-better -s make-interfaces-feel-better -g -a opencode -y` |
| `code-review` | `mattpocock/skills` | `npx skills add mattpocock/skills -s code-review -g -a opencode -y` |
| `diagnosing-bugs` | `mattpocock/skills` | `npx skills add mattpocock/skills -s diagnosing-bugs -g -a opencode -y` |
| `grill-me` | `mattpocock/skills` | `npx skills add mattpocock/skills -s grill-me -g -a opencode -y` |
| `writing-for-agents` | `mattpocock/skills` | `npx skills add mattpocock/skills -s writing-for-agents -g -a opencode -y` |
| `security-best-practices` | `openai/skills` | `npx skills add openai/skills -s security-best-practices -g -a opencode -y` |
| `impeccable` | `pbakaus/impeccable` | `npx skills add pbakaus/impeccable -s impeccable -g -a opencode -y` |
| `tech-resume` | `mzupan/tech-resume` | `npx skills add mzupan/tech-resume -s tech-resume -g -a opencode -y` |
| `graphify` | `Graphify-Labs/graphify` | `pip install graphifyy && graphify install --platform agents` (o `uv tool install graphifyy`; no está en `.skill-lock.json`, excluida a mano en `scripts/sync.sh`) |
| `remotion-best-practices` | `remotion-dev/skills` | `npx skills add remotion-dev/skills -s remotion-best-practices -g -a opencode -y` |
| `ub-mode` | `unclebob/ub-mode` | `npx skills add unclebob/ub-mode -s ub-mode -g -a opencode -y` |
| `web-design-guidelines` | `vercel-labs/agent-skills` | `npx skills add vercel-labs/agent-skills -s web-design-guidelines -g -a opencode -y` |
| `find-skills` | `vercel-labs/skills` | `npx skills add vercel-labs/skills -s find-skills -g -a opencode -y` |

## Requisitos de sistema

Algunas skills necesitan herramientas fuera de la skill:

- `remotion-best-practices`: Node.js (`npx remotion studio`).
- `accessibility`: `npm install -g @axe-core/cli` y `npx lighthouse`.
- `design-references`: Python + Playwright. `python -m venv .venv && .venv/bin/pip install -r requirements.txt && .venv/bin/playwright install chromium` (el `requirements.txt` está en la skill, el `.venv` no se versiona).
- `frontend-slides`: `pip install python-pptx` para convertir PPTX; Node + Vercel CLI (`npx vercel`) para desplegar.
- `graphify`: CLI `graphifyy` vía uv (`uv tool install graphifyy`); el comando es `graphify`.

Skills propias (sin origen externo) están en `skills/` de este repo.
