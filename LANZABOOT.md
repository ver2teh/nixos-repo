# Secure Boot (Lanzaboote) : procédure par machine

Fait pour `nixos-home`. À refaire pour `nixos-laptop` avec sa propre clé de secours.
Prérequis : NixOS en UEFI, disque chiffré (LUKS), config à jour (`git pull`),
input `lanzaboote` dans `flake.nix`, `boot.nix` de la machine avec `boot.lanzaboote`.

## 0. Avant de commencer

- Clé USB NixOS bootable, **testée** (elle ne démarre pas sous Secure Boot actif :
  désactiver Secure Boot dans le BIOS pour s'en servir).
- Taille de la partition EFI : `df -h /boot` (512 Mo minimum).
- Secure Boot reste **désactivé** jusqu'à l'étape 5.

## 1. Clés

```bash
sudo nix shell nixpkgs#sbctl -c sbctl create-keys
sudo ls /var/lib/sbctl        # doit contenir keys/ et GUID
```

## 2. Installer le chargeur (sans toucher au système en cours)

```bash
cd ~/nixos-config
sudo nixos-rebuild boot --flake .#nixos-laptop --impure
sudo nix shell nixpkgs#sbctl -c sbctl verify
```

Tout `/boot/EFI/Linux/*.efi`, `BOOT/BOOTX64.EFI` et `systemd/systemd-bootx64.efi`
doivent être en ✓. Les ✗ sur GRUB et sur `/boot/EFI/nixos/kernel-*.efi`
sont normaux à ce stade (les kernels de Lanzaboote sont vérifiés par empreinte).

## 3. Premier démarrage sur systemd-boot

L'entrée GRUB est encore en tête de l'ordre de démarrage du firmware :
ouvrir le menu de démarrage (F12 / Échap) et choisir **« UEFI OS »**.

```bash
sudo bootctl status --no-pager | grep -E "Secure Boot|Current Entry|Product"
# attendu : systemd-boot, lanzastub, Secure Boot: disabled
sudo nix shell nixpkgs#efibootmgr -c efibootmgr -v
```

Mettre l'entrée « UEFI OS » en tête (adapter les identifiants à la sortie) :

```bash
sudo nix shell nixpkgs#efibootmgr -c efibootmgr -o <ID_UEFI_OS>,<ID_GRUB>
```

## 4. BIOS : effacer les clés (mode Setup)

Redémarrer dans le BIOS, section Secure Boot > Key Management : « Reset to Setup Mode »
ou « Erase all Secure Boot Settings » (**pas** « Restore Factory Keys »).
Laisser Secure Boot désactivé et redémarrer sur NixOS :

```bash
sudo nix shell nixpkgs#sbctl -c sbctl status
# attendu : Setup Mode: ✗ Enabled (affiché ainsi par sbctl), Vendor Keys: none
sudo nix shell nixpkgs#sbctl -c sbctl enroll-keys --microsoft
```

## 5. BIOS : activer Secure Boot et protéger

- Activer Secure Boot (sur ASUS : OS Type = « Windows UEFI mode »).
- Mettre un **mot de passe administrateur** (pas le mot de passe utilisateur).
- Le noter dans un endroit sûr.

```bash
sudo bootctl status --no-pager | grep "Secure Boot"
# attendu : enabled (user)
```

## 6. Liste de révocation (dbx) via fwupd

La variable `dbx` est vide après un reset des clés.

```bash
sudo fwupdmgr refresh
sudo fwupdmgr get-devices | grep -A8 "UEFI dbx"      # noter l'identifiant
sudo fwupdmgr update <ID_DBX>
ls -l /sys/firmware/efi/efivars/dbx-*                  # doit exister, plusieurs ko
sudo fwupdmgr modify-remote lvfs AutomaticReports false
```

## 7. Valider un rebuild sous Secure Boot

Provoquer une nouvelle génération (par exemple via `system.nixos.tags`), puis :

```bash
./rebuild.sh
sudo nix shell nixpkgs#sbctl -c sbctl verify          # la nouvelle génération en ✓
# redémarrer, puis :
sudo bootctl status --no-pager | grep -E "Secure Boot|Current Entry"
```

## 8. Nettoyage (uniquement après l'étape 7)

```bash
sudo nix-env --delete-generations +1 -p /nix/var/nix/profiles/system
sudo nix-collect-garbage
sudo nixos-rebuild boot --flake .#nixos-laptop --impure
sudo nix shell nixpkgs#efibootmgr -c efibootmgr -B -b <ID_GRUB>
sudo ls /boot /boot/EFI
sudo rm -r /boot/EFI/NixOS-boot /boot/grub /boot/kernels
sudo rm -f /boot/loader/entries/nixos-generation-1.conf
sudo nix shell nixpkgs#sbctl -c sbctl verify
```

Ne **jamais** supprimer `/boot/EFI/nixos` (kernels de Lanzaboote), `/boot/EFI/Linux`,
`/boot/EFI/BOOT` ni `/boot/EFI/systemd`.

## Retour en arrière

- Secure Boot bloque le démarrage : BIOS > désactiver Secure Boot.
- Une génération ne démarre pas : choisir la précédente dans le menu systemd-boot (espace).
- Dernier recours : clé USB NixOS, `cryptsetup open`, `mount`, `nixos-enter`.
