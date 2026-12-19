#!/usr/bin/env bash
set -euo pipefail

if [ "$(id -u)" -eq 0 ]; then
    echo "✗ Lance ce script sans sudo (évaluation en utilisateur, root seulement pour l'activation)." >&2
    exit 1
fi

HOST="${1:-$(hostname)}"
ACTION="${2:-switch}"
REPO="$HOME/nixos-config"

export PERSONAL_INFO="${PERSONAL_INFO:-$HOME/.personal-info/local.nix}"
if [ ! -f "$PERSONAL_INFO" ]; then
    echo "✗ $PERSONAL_INFO introuvable (modèle : $REPO/local_exemple.nix)" >&2
    exit 1
fi

echo "→ $ACTION : $HOST"
echo "  infos perso : $PERSONAL_INFO"

HELP="$(nixos-rebuild --help 2>&1 || true)"

if grep -q -- '--sudo' <<<"$HELP"; then
    sudo -v
    nixos-rebuild "$ACTION" --sudo --flake "path:$REPO#$HOST" --impure
else
    echo "  (ce nixos-rebuild n'a pas --sudo : évaluation en root)"
    sudo --preserve-env=PERSONAL_INFO nixos-rebuild "$ACTION" --flake "path:$REPO#$HOST" --impure
fi
