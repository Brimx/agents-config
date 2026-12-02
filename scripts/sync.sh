#!/usr/bin/env bash
# Copia la configuración viva (~/.agents, ~/.config/opencode) al repo, muestra
# los cambios y, si se pide, hace commit y push.
#
# Uso: scripts/sync.sh            muestra el diff, no toca git
#      scripts/sync.sh -m "msg"   copia, commitea y hace push
set -euo pipefail

REPO="$(cd "$(dirname "$0")/.." && pwd)"
AGENTS="$HOME/.agents"
OPENCODE="$HOME/.config/opencode"
MSG=""
while getopts "m:" opt; do
  case "$opt" in
    m) MSG="$OPTARG" ;;
    *) echo "Uso: $0 [-m \"mensaje\"]" >&2; exit 2 ;;
  esac
done

RSYNC_EXCLUDES=(
  --exclude '.venv/' --exclude 'venv/' --exclude 'node_modules/'
  --exclude '__pycache__/' --exclude '*.pyc' --exclude '.git/'
  --exclude '*.db' --exclude '*.sqlite' --exclude '*.log'
)

mkdir -p "$REPO/agents" "$REPO/skills" "$REPO/opencode"
cp -L "$AGENTS/AGENTS.md" "$AGENTS/AGENTS.local.md" "$AGENTS/mcp.json" "$AGENTS/.skill-lock.json" "$REPO/agents/"
# Las skills de terceros (con origen en .skill-lock.json) no se versionan: se instalan con SKILLS.md.
THIRD_PARTY=$(python3 -c 'import json,sys; print("\n".join(json.load(open(sys.argv[1]))["skills"].keys()))' "$AGENTS/.skill-lock.json")
THIRD_EXCLUDES=()
while IFS= read -r s; do [[ -n "$s" ]] && THIRD_EXCLUDES+=(--exclude "/$s/"); done <<< "$THIRD_PARTY"
rsync -aL --delete "${RSYNC_EXCLUDES[@]}" "${THIRD_EXCLUDES[@]}" "$AGENTS/skills/" "$REPO/skills/"
cp "$OPENCODE/opencode.json" "$OPENCODE/cli.json" "$OPENCODE/opencode-mem.jsonc" "$OPENCODE/package.json" "$REPO/opencode/"
rsync -a --delete "$OPENCODE/agents/" "$REPO/opencode/agents/"
rsync -a --delete "$OPENCODE/skills/" "$REPO/opencode/skills/"

cd "$REPO"
if [[ -z "$(git status --porcelain)" ]]; then
  echo "Sin cambios respecto al repo."
  exit 0
fi

git add -A
git status --short

if [[ -z "$MSG" ]]; then
  echo
  echo "Cambios copiados. Para commitear: scripts/sync.sh -m \"mensaje\""
  git reset -q
  exit 0
fi

git commit -q -m "$MSG"
git push -q origin main
echo "Commit y push hechos: $(git log --oneline -1)"
