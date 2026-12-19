# My NixOS config

A flake for two laptops (one for work with very low spec, one for home with gaming), with a tiling Wayland desktop.

SORRY for having mixed french and English comments in my code, I switch language sometimes and don't take attention on homogenization ^^'

([niri](https://github.com/YaLTeR/niri)), a LaTeX/Markdown-oriented
[nixvim](https://github.com/nix-community/nixvim) setup, secrets managed with
[sops-nix](https://github.com/Mic92/sops-nix) and Secure Boot via
[Lanzaboote](https://github.com/nix-community/lanzaboote).

It is a personal configuration, not a framework. Feel free to read, copy, or draw inspiration from it !

See:
[What you can borrow](#what-you-can-borrow) and
[Adapting it to your machine](#adapting-it-to-your-machine).

## Inside this repo

| Area                           | Choice                                                                                                                                                                                |
| ------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Base                           | `nixos-unstable`, flakes, home-manager as a NixOS module                                                                                                                              |
| Boot                           | LUKS (ext4) + Lanzaboote (Secure Boot), see [LANZABOOT.md](LANZABOOT.md)                                                                                                              |
| Session                        | greetd + tuigreet → niri (scrollable tiling, `Alt` as modifier)                                                                                                                       |
| Bar / launcher / notifications | waybar (custom modules), rofi, mako                                                                                                                                                   |
| Theme                          | stylix, catppuccin-macchiato, Luciole + JetBrainsMono Nerd                                                                                                                            |
| Terminal                       | kitty, zsh (oh-my-zsh, eza, bat, fzf, zoxide), tmux                                                                                                                                   |
| Editor                         | neovim through nixvim: vimtex + zathura, UltiSnips snippets, blink-cmp, treesitter, LSP (nixd, basedpyright, ruff, texlab, lua_ls, marksman, bashls), conform, telescope, oil, neogit |
| Browser                        | Zen Browser (hardened through policies), Firefox                                                                                                                                      |
| Mail                           | Thunderbird, Proton Mail through protonmail-bridge                                                                                                                                    |
| Secrets                        | sops-nix with age (one user key + one key per machine)                                                                                                                                |
| Network                        | Mullvad VPN, work VPN through openconnect, NetworkManager                                                                                                                             |
| Misc                           | rootless Docker, fprintd, rclone WebDAV mount, mpv feed browser                                                                                                                       |

### Hosts

| Host           | Hardware                                        | Notes                                                                                              |
| -------------- | ----------------------------------------------- | -------------------------------------------------------------------------------------------------- |
| `nixos-home`   | ASUS ROG laptop, Intel + NVIDIA (PRIME offload) | Full profile (`home.nix`), Steam, gamescope, `asusd`                                               |
| `nixos-laptop` | ThinkPad E560 (2 cores, little RAM)             | Light profile (`home-laptop.nix`), 1 build job, zram, earlyoom, TLP with 40–80 % charge thresholds |

## Repository layout

```
.
├── flake.nix                 # inputs + the two nixosConfigurations
├── flake.lock
├── hosts/
│   ├── common/               # shared system configuration
│   │   ├── basesystem/       #   users, locale, boot, power, sops (SPEC_home / SPEC_laptop per host)
│   │   ├── programs/         #   system-wide programs
│   │   ├── services/         #   VPNs, ssh keys, android, ...
│   │   ├── style/            #   stylix, fonts
│   │   └── caches.nix        #   extra binary caches
│   ├── nixos-home/           # configuration.nix + hardware-configuration.nix
│   └── nixos-laptop/
├── home/main/                # home-manager
│   ├── home.nix              #   entry point (full)
│   ├── home-laptop.nix       #   entry point (light machine)
│   ├── shared.nix            #   shared between the two
│   ├── externalDotfiles.nix  #   out-of-store symlinks to ./dotfiles
│   └── config/
│       ├── code/             #   git, dev tools
│       ├── interface/        #   terminal (kitty, zsh, tmux, neovim) and window-manager (niri, waybar, mako)
│       ├── packages/         #   package lists + per-application modules (others/, zen/)
│       └── system/           #   sops, mail accounts, webdav, ssh
├── dotfiles/                 # files linked as-is (rofi, mpv, inkscape, wallpaper)
├── secrets/
│   └── secrets.example.yaml  # template of the encrypted secrets (see below)
├── .sops.yaml                # age recipients (placeholders)
├── local_exemple.nix         # template of the personal information file
├── install.sh                # guided installation of a host
├── rebuild.sh                # rebuild without updating inputs
├── update.sh                 # update flake inputs, then rebuild
└── LANZABOOT.md              # Secure Boot procedure
```

## What you can borrow

Most of these are self-contained and easy to lift into another config:

- **niri**: keybindings, window rules, animations, input and output settings
  → `home/main/config/interface/window-manager/niri/`
- **waybar**: one file per module, with drawer groups, a TLP profile switcher and
  VPN toggles, themed from stylix colours
  → `home/main/config/interface/window-manager/waybar/`
- **nixvim for LaTeX / Markdown**: vimtex, ~900 lines of UltiSnips snippets, treesitter-based math context
  → `home/main/config/interface/terminal/neovim/`
- **Zen Browser** policies, preferences and extension allow-list
  → `home/main/config/packages/others/zen/`
- **Work VPN** as a sudo-without-password command plus a waybar switch
  → `hosts/common/services/vpn_travail.nix`
- **Low-RAM laptop tuning**
  → `hosts/nixos-laptop/` and `hosts/common/basesystem/SPEC_laptop/`
- **mpv feed browser** (YouTube / Twitch subscriptions from CSV files)
  → `dotfiles/mpv/feeds.lua`
- **Secure Boot with Lanzaboote**, step by step → [LANZABOOT.md](LANZABOOT.md)

## Installation

## Installation

> [!IMPORTANT]
> The scripts assume the repository lives in `~/nixos-config`.

1. Install NixOS normally (UEFI boot is required for Secure Boot; I use LUKS full-disk encryption with swap).
   Reboot into the installed system.
2. Clone the repository:
    ```bash
    nix-shell -p git --run "git clone https://github.com/<you>/nixos-config.git ~/nixos-config"
    ```
3. Create your personal information file, **outside the repository**
   (it holds your user name, full name and mail addresses):
    ```bash
    mkdir -p ~/.personal-info
    cp ~/nixos-config/local_exemple.nix ~/.personal-info/local.nix
    $EDITOR ~/.personal-info/local.nix
    ```
    `flake.nix` reads it through the `PERSONAL_INFO` environment variable (default `~/.personal-info/local.nix`), which is why builds use `--impure`.
4. Prepare your secrets: see [Secrets](#secrets).
5. Run the installer:
    ```bash
    cd ~/nixos-config
    ./install.sh nixos-home      # or nixos-laptop; without argument it shows a menu
    ```
    It checks the age keys, creates the Secure Boot keys, copies the generated `hardware-configuration.nix` into the host directory (and tightens the `/boot` permissions), then builds the system with `nixos-rebuild boot`.
6. Reboot, then follow [LANZABOOT.md](LANZABOOT.md) to enable Secure Boot.

> [!NOTE]
> The installation from a bare command line is not covered. On an old machine,
> use the `nixos-laptop` host: it relies on binary caches to avoid compiling
> locally.

## Daily use

```bash
./rebuild.sh              # rebuild the current host without updating inputs
./rebuild.sh nixos-home boot   # explicit host / action (switch | boot | test | build)
./update.sh               # nix flake update, then rebuild
```

Run them **without `sudo`**: evaluation happens as your user and `sudo` is only used to activate the system.

Cleaning:

```bash
nix-collect-garbage -d
sudo nix-collect-garbage -d
sudo nix-store --optimise
```

### Adding a package

1. Find it: `nix search nixpkgs <name>`.
2. Decide where it goes: system-wide → `hosts/`, per user → `home/`.
3. Prefer a home-manager `programs.<name>` module when one exists ([options search](https://home-manager-options.extranix.com/)), otherwise `home.packages = [ pkgs.<name> ];`.
4. Package too old: use an input pinned to `nixpkgs-unstable`; not in nixpkgs yet: look for an official upstream flake and add it as an input.

## Keybindings (niri)

The modifier is `Alt`. Idea: `Alt` focuses and opens, `Ctrl+Alt` resizes, `Super` moves. Movement uses vim keys: `h` left, `j` down, `k` up, `l` right, `a` / `b` previous / next monitor.

| Keys                               | Action                                                  |
| ---------------------------------- | ------------------------------------------------------- |
| `Alt+Q`                            | terminal (kitty)                                        |
| `Alt+X` / `Alt+C`                  | rofi: applications / file browser                       |
| `Alt+D`                            | file manager (Nautilus)                                 |
| `Alt+F` / `Alt+T` / `Alt+Z`        | Zen / Thunderbird / Zotero                              |
| `Alt+Tab`                          | overview                                                |
| `Alt+F4`                           | close window                                            |
| `Alt+H` `L`                        | focus column left / right                               |
| `Alt+J` `K`                        | focus workspace down / up                               |
| `Alt+A` `B`                        | focus monitor left / right                              |
| `Super+H` `L` `J` `K` `A` `B`      | move column / to workspace / to monitor                 |
| `Ctrl+Alt+H` `L` `J` `K`           | resize ∓10 % (width / height)                           |
| `Ctrl+Alt+P`                       | cycle preset widths                                     |
| `Ctrl+Alt+M`                       | expand column to the available width                    |
| `Ctrl+W`                           | toggle floating, `Alt+W` switch focus floating ↔ tiling |
| `F5`                               | fullscreen                                              |
| `Ctrl+Alt+O`                       | toggle the window opacity rule                          |
| `Print`, `Ctrl+Print`, `Alt+Print` | screenshot: selection, screen, window                   |
| `Ctrl+Alt+Delete`                  | lock the screen (swaylock)                              |
| `Ctrl+Super+M`                     | quit niri                                               |

The full list is in `home/main/config/interface/window-manager/niri/conf/keybind.nix`.

## Secrets

Secrets live in `secrets/secrets.yaml`, encrypted with [sops](https://github.com/getsops/sops) and [age](https://github.com/FiloSottile/age), and are decrypted at activation by sops-nix. **A real `secrets.yaml` is not published** (it would be useless to you anyway): the repository ships `secrets/secrets.example.yaml` and a `.sops.yaml` with placeholder keys.

1. Create the key directories and your personal key:
    ```bash
    mkdir -p ~/.config/sops/age
    nix shell nixpkgs#age -c age-keygen -o ~/.config/sops/age/keys.txt
    ```
2. Create the machine key (used by the system-level sops):
    ```bash
    sudo mkdir -p /var/lib/sops-nix
    nix shell nixpkgs#age -c age-keygen -o /tmp/age-key.txt
    sudo mv /tmp/age-key.txt /var/lib/sops-nix/key.txt
    sudo chmod 600 /var/lib/sops-nix/key.txt
    ```
3. Print the public keys and put them in `.sops.yaml` (one for you, one per host):
    ```bash
    nix shell nixpkgs#age -c age-keygen -y ~/.config/sops/age/keys.txt
    sudo nix shell nixpkgs#age -c age-keygen -y /var/lib/sops-nix/key.txt
    ```
4. Create and encrypt your file:
    ```bash
    cp secrets/secrets.example.yaml secrets/secrets.yaml
    nix shell nixpkgs#sops -c sops secrets/secrets.yaml      # replace the dummy values
    ```
    If you edited the plain file by hand instead: `sops -e -i secrets/secrets.yaml`.
5. After adding a host or a person in `.sops.yaml`:
    ```bash
    nix shell nixpkgs#sops -c sops updatekeys secrets/secrets.yaml
    ```

Back up your private age key somewhere safe (a password manager): without it the secrets cannot be recovered. Add `secrets/secrets.yaml` to `.gitignore` (or keep it in a separate private repository) if you fork this one publicly.

### Removing what you don't use

The secrets are wired in a few modules: `hosts/common/services/ssh-keys.nix`, `hosts/common/services/vpn_travail.nix`, `home/main/config/system/emailAccounts_*.nix` and `home/main/config/system/webdav.nix`.
If you don't need one of them, remove it from `secrets.yaml` **and** from the module that declares it, otherwise sops-nix will fail at activation.

### Proton Mail

Proton needs a local bridge that decrypts mail for Thunderbird.

1. Stop the service: `systemctl --user stop protonmail-bridge`
2. Log in and read the bridge credentials:
    ```bash
    protonmail-bridge --cli
    >>> login      # sign in, wait for the sync to end
    >>> info       # note the bridge password and the ports
    ```
3. Store the bridge password in `secrets.yaml` (`mail/proton-password_<host>`),
   then rebuild.

## Adapting it to your machine

Things that are specific to my setup and that you will want to change:

- **Hardware**: `hosts/*/hardware-configuration.nix` is generated at install time (`install.sh` copies it). The NVIDIA / PRIME settings are in `hosts/common/basesystem/SPEC_home/`; the ThinkPad specifics in `SPEC_laptop/`.
- **Locale, time zone, keyboard**: French. See `hosts/common/basesystem/language.nix`, `SPEC_*/system.nix`, niri's `conf/input.nix`, and the `fr` spell-check language in neovim.
- **Work VPN**: `hosts/common/services/vpn_travail.nix` contains my institution's server and auth group. Change them or remove the module and its waybar switch (`waybar/modules/vpn-travail.nix`).
- **Accounts**: the mail accounts (Proton, work, Zaclys), the Zaclys WebDAV mount and the SSH hosts in `home/main/config/system/` follow my providers.
- **Adding a host**: copy `hosts/nixos-home`, declare it in `flake.nix` (`nixosConfigurations.<name>`), add it to the menu in `install.sh` and to `.sops.yaml`.
- **Eduroam** (universities): get the installer for _your_ institution from <https://cat.eduroam.org>, then run it with `dbus-python` available:
    ```bash
    nix-shell -p "python3.withPackages (ps: with ps; [ dbus-python ])" --run "python3 eduroam-linux-*.py"
    ```

## Notes

- Mullvad runs with lockdown mode, auto-connect and quantum-resistant tunnels.
- KeePassXC is the secret service (gnome-keyring is disabled).

## Credits and license

Built on the work of the NixOS, home-manager, niri-flake, stylix, nixvim,
sops-nix and Lanzaboote communities.

Released under the GPL-3.0 license, see `LICENSE`.
