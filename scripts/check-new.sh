#!/usr/bin/env bash
# Avisa solo si hay skills nuevas en ~/.agents/skills que aún no están en el repo.
# No copia ni commitea nada. Sale con código 1 si hay novedades (útil para un timer).
#
# Uso: scripts/check-new.sh
set -euo pipefail

REPO="$(cd "$(dirname "$0")/.." && pwd)"
SKILLS="$HOME/.agents/skills"

new=()
for dir in "$SKILLS"/*/; do
  name="$(basename "$dir")"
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
