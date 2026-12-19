#!/usr/bin/env bash
set -euo pipefail

if [ "$(id -u)" -eq 0 ]; then
    echo "✗ Lance ce script sans sudo (en utilisateur normal)." >&2
    exit 1
fi
if [ ! -d /sys/firmware/efi ]; then
    echo "✗ Système démarré en BIOS/legacy : Lanzaboote (Secure Boot) exige l'UEFI." >&2
    exit 1
fi

REPO="$HOME/nixos-config"
# Emplacement UNIQUE des infos personnelles (lu par flake.nix, hors dépôt)
export PERSONAL_INFO="${PERSONAL_INFO:-$HOME/.personal-info/local.nix}"
NIX=(nix --extra-experimental-features "nix-command flakes")

# Cache binaire supplémentaire (s'ajoute à ceux déjà déclarés dans la config)
EXTRA_SUBS="https://nix-community.cachix.org"
EXTRA_KEYS="nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="

# ── 1. Choix du host ─────────────────────────────────────────────────
HOST="${1:-}"
if [ -z "$HOST" ]; then
    echo "Quelle machine installer ?"
    echo "  1) nixos-home    (portable maison, ASUS ROG)"
    echo "  2) nixos-laptop  (ThinkPad E560 : léger, peu de RAM)"
    read -rp "Choix [1/2] : " choix
    case "$choix" in
    1) HOST="nixos-home" ;;
    2) HOST="nixos-laptop" ;;
    *)
        echo "Choix invalide." >&2
        exit 1
        ;;
    esac
fi

if [ ! -d "$REPO/hosts/$HOST" ]; then
    echo "✗ Host inconnu : $HOST. Hosts disponibles :" >&2
    ls "$REPO/hosts/" >&2
    exit 1
fi
echo "→ Installation du host : $HOST"

# ── 2. Infos personnelles (hors dépôt) ───────────────────────────────
mkdir -p "$(dirname "$PERSONAL_INFO")"
if [ ! -f "$PERSONAL_INFO" ]; then
    echo "→ $PERSONAL_INFO absent : création depuis le modèle."
    cp "$REPO/local_exemple.nix" "$PERSONAL_INFO"
    chmod 600 "$PERSONAL_INFO"
    "${EDITOR:-nano}" "$PERSONAL_INFO"
fi
if cmp -s "$PERSONAL_INFO" "$REPO/local_exemple.nix"; then
    echo "✗ $PERSONAL_INFO est identique au modèle : remplis-le avant de continuer." >&2
    exit 1
fi
echo "✓ infos perso OK ($PERSONAL_INFO)"

USER_KEY="$HOME/.config/sops/age/keys.txt"
if [ ! -f "$USER_KEY" ]; then
    mkdir -p "$(dirname "$USER_KEY")"
    echo "✗ Clé age personnelle absente : $USER_KEY"
    echo "  → Récupère-la dans Bitwarden et colle-la dans ce fichier."
    echo "    (N'en génère PAS une nouvelle : elle ne déchiffrerait rien.)"
    read -rp "Appuie sur Entrée une fois le fichier en place... " _
    if [ ! -f "$USER_KEY" ]; then
        echo "✗ Toujours absente, arrêt." >&2
        exit 1
    fi
    chmod 600 "$USER_KEY"
fi
echo "✓ clé age personnelle présente"

if ! sudo test -f /var/lib/sops-nix/key.txt; then
    echo "→ Génération de la clé age de la machine..."
    sudo install -d -m 700 /var/lib/sops-nix
    sudo "${NIX[@]}" shell nixpkgs#age -c age-keygen -o /var/lib/sops-nix/key.txt
    sudo chmod 600 /var/lib/sops-nix/key.txt

    PUBKEY="$(sudo "${NIX[@]}" shell nixpkgs#age -c age-keygen -y /var/lib/sops-nix/key.txt)"
    echo "─────────────────────────────────────────────────────────"
    echo "  Clé publique de $HOST : $PUBKEY"
    echo "  → Ajoute-la dans .sops.yaml (host_${HOST//-/_})"
    echo "  → Puis, depuis un poste qui sait déjà déchiffrer :"
    echo "      nix shell nixpkgs#sops --command sops updatekeys secrets/secrets.yaml"
    echo "  → Sans cela, le rebuild échouera : sops ne pourra pas déchiffrer"
    echo "    les secrets pour cette machine."
    echo "─────────────────────────────────────────────────────────"
    read -rp "Appuie sur Entrée une fois .sops.yaml mis à jour et updatekeys effectué... " _
else
    echo "✓ clé age machine présente (/var/lib/sops-nix/key.txt)"
fi

if ! sudo test -d /var/lib/sbctl/keys; then
    echo "→ Création des clés Secure Boot (sbctl)..."
    sudo "${NIX[@]}" shell nixpkgs#sbctl -c sbctl create-keys
fi
echo "✓ clés Secure Boot présentes (/var/lib/sbctl)"

HW_SRC="/etc/nixos/hardware-configuration.nix"
HW_DST="$REPO/hosts/$HOST/hardware-configuration.nix"
if [ ! -f "$HW_SRC" ]; then
    echo "✗ $HW_SRC introuvable." >&2
    exit 1
fi
cp "$HW_SRC" "$HW_DST"
sed -i 's/fmask=0022/fmask=0077/; s/dmask=0022/dmask=0077/' "$HW_DST"
echo "✓ hardware-configuration copié dans $HW_DST (pense à le vérifier avec git diff)"

echo "→ Rebuild (peut être long, un job à la fois) : $HOST"
sudo --preserve-env=PERSONAL_INFO nixos-rebuild boot \
    --flake "path:$REPO#$HOST" \
    --impure \
    --option extra-substituters "$EXTRA_SUBS" \
    --option extra-trusted-public-keys "$EXTRA_KEYS" \
    --option max-jobs 1

cat <<EOF

✓ Terminé pour $HOST.

Suite (Secure Boot reste DÉSACTIVÉ pour l'instant) :
  1. Redémarrer et vérifier que le système démarre :
       sudo bootctl status --no-pager | grep -E "Secure Boot|Current Entry"
  2. Vérifier les signatures :
       sudo nix shell nixpkgs#sbctl -c sbctl verify
  3. Activer Secure Boot en suivant LANZABOOT.md (étapes BIOS : mode Setup,
     sbctl enroll-keys --microsoft, activation, mot de passe administrateur,
     mise à jour de la dbx via fwupd).
  4. Ne pas oublier de commiter hosts/$HOST/hardware-configuration.nix.
EOF
