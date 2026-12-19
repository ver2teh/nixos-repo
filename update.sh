#!/usr/bin/env bash
set -euo pipefail

if [ "$(id -u)" -eq 0 ]; then
    echo "✗ Lance ce script sans sudo." >&2
    exit 1
fi

HOST="${1:-$(hostname)}"
REPO="$HOME/nixos-config"

cd "$REPO"
echo "→ Mise à jour des inputs puis rebuild : $HOST"

nix flake update
git --no-pager diff --stat -- flake.lock || true

"$REPO/rebuild.sh" "$HOST"

echo "✓ Terminé. Si tout fonctionne : git add flake.lock && git commit -m 'update'"
