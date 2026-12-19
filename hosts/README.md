# Présentation

Dans hosts sont déclarés :

- les configurations système
- les packages installés system-wide (indépendants des users)
- les services nécessaires
- les configurations machine (générés et récupérés dans `/nix`)

# Structure

```
.
├── common
│   ├── basesystem
│   │   ├── bluetooth.nix
│   │   ├── language.nix
│   │   ├── secrets.nix
│   │   ├── SPEC_home
│   │   │   ├── boot.nix
│   │   │   ├── drivers_video.nix
│   │   │   ├── memory.nix
│   │   │   ├── power_management.nix
│   │   │   └── system.nix
│   │   ├── SPEC_laptop
│   │   │   ├── boot.nix
│   │   │   ├── drivers_video.nix
│   │   │   ├── memory.nix
│   │   │   ├── power_management.nix
│   │   │   └── system.nix
│   │   ├── system_saves.nix
│   │   └── users.nix
│   ├── caches.nix
│   ├── niri.nix
│   ├── programs
│   │   └── SPEC_home
│   │   ├── gamescope.nix
│   │   └── steam.nix
│   ├── services
│   │   ├── android_root.nix
│   │   ├── fwupd.nix
│   │   ├── gnome-keyring.nix
│   │   ├── greetd.nix
│   │   ├── gvfs.nix
│   │   ├── mullvad.nix
│   │   ├── networkmanager.nix
│   │   ├── protonmail.nix
│   │   ├── sound.nix
│   │   ├── SPEC_home
│   │   │   └── disk.nix
│   │   ├── ssh-keys.nix
│   │   └── vpn_travail.nix
│   ├── style
│   │   ├── fonts.nix
│   │   └── stylix.nix
│   ├── system_packages.nix
│   ├── temp.nix
│   └── wayland.nix
├── nixos-home
│   ├── configuration.nix
│   └── hardware-configuration.nix
├── nixos-laptop
│   ├── configuration.nix
│   └── hardware-configuration.nix
└── README.md

```

```

```
