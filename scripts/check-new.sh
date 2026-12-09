#!/usr/bin/env bash
# Avisa solo si hay skills propias nuevas en ~/.agents/skills que aún no están en el repo.
# Las de terceros (en .skill-lock.json) se ignoran: se instalan con SKILLS.md.
# No copia ni commitea nada. Sale con código 1 si hay novedades (útil para un timer).
#
# Uso: scripts/check-new.sh
set -euo pipefail

REPO="$(cd "$(dirname "$0")/.." && pwd)"
SKILLS="$HOME/.agents/skills"

new=()
THIRD_PARTY="$(python3 -c 'import json,sys; print(" ".join(json.load(open(sys.argv[1]))["skills"].keys()))' "$REPO/agents/.skill-lock.json") graphify"
for dir in "$SKILLS"/*/; do
  name="$(basename "$dir")"
  if [[ " $THIRD_PARTY " == *" $name "* ]]; then continue; fi
  if [[ ! -d "$REPO/skills/$name" ]]; then
    new+=("$name")
  fi
done

if (( ${#new[@]} == 0 )); then
  exit 0
fi

echo "Skills nuevas sin registrar en el repo:"
printf '  - %s\n' "${new[@]}"
echo "Ejecuta scripts/sync.sh -m \"Añade skill <nombre>\" tras revisarlas."
exit 1
