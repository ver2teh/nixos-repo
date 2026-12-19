# HOME MANAGER

## Présentation

Home Manager permet de gérer le système "par utilisateur". Ici sont entrées les déclarations destinées à un utilisateur particulier (pas system-wide contrairement à ce qui est déclaré dans hosts).

Il existe 2 types de déclarations :

- programs (à privilégier) : permet de configurer directement le programme avec nix
- packages (si programs inexistant) : ne permet pas de configurer, si besoin il faut passer par des dotfiles appelés par le fichier `externalDotfiles`

Ici, je sépare deux types de hosts, pour éviter des installations trop lourdes sur mon laptop. Il y a donc un home-laptop et un home dans lesquels les appels aux programs/packages sont faits.

## Structure

```
.
└── main
    ├── config
    │   ├── code
    │   │   └── texlive.nix
    │   ├── interface
    │   │   ├── terminal
    │   │   │   ├── kitty.nix
    │   │   │   ├── neovim
    │   │   │   │   ├── config
    │   │   │   │   │   ├── autocmds.nix
    │   │   │   │   │   ├── colorscheme.nix
    │   │   │   │   │   ├── extraplugins.nix
    │   │   │   │   │   ├── ftplugins.nix
    │   │   │   │   │   ├── keymaps.nix
    │   │   │   │   │   ├── options.nix
    │   │   │   │   │   ├── packages.nix
    │   │   │   │   │   ├── plugins.nix
    │   │   │   │   │   └── snippets.nix
    │   │   │   │   ├── neovim.nix
    │   │   │   │   ├── plugins
    │   │   │   │   │   ├── blink-cmp.nix
    │   │   │   │   │   ├── conform-nvim.nix
    │   │   │   │   │   ├── gitsigns.nix
    │   │   │   │   │   ├── lsp.nix
    │   │   │   │   │   ├── lualine.nix
    │   │   │   │   │   ├── markdown.nix
    │   │   │   │   │   ├── mini.nix
    │   │   │   │   │   ├── neogit.nix
    │   │   │   │   │   ├── noice.nix
    │   │   │   │   │   ├── oil.nix
    │   │   │   │   │   ├── snacks.nix
    │   │   │   │   │   ├── telescope.nix
    │   │   │   │   │   ├── tmux-navigator.nix
    │   │   │   │   │   ├── todo.nix
    │   │   │   │   │   ├── treesitter.nix
    │   │   │   │   │   ├── ultisnips.nix
    │   │   │   │   │   ├── vimtex.nix
    │   │   │   │   │   ├── web-devicons.nix
    │   │   │   │   │   └── which-key.nix
    │   │   │   │   └── snippets
    │   │   │   │       ├── markdown.snippets
    │   │   │   │       ├── matlab.snippets
    │   │   │   │       ├── texmath.snippets
    │   │   │   │       └── tex.snippets
    │   │   │   ├── tmux.nix
    │   │   │   └── zsh.nix
    │   │   └── window-manager
    │   │       ├── mako.nix
    │   │       ├── niri
    │   │       │   ├── conf
    │   │       │   │   ├── animations.nix
    │   │       │   │   ├── gestures.nix
    │   │       │   │   ├── input.nix
    │   │       │   │   ├── keybind.nix
    │   │       │   │   ├── layer-rules.nix
    │   │       │   │   ├── layout.nix
    │   │       │   │   ├── misc.nix
    │   │       │   │   ├── output.nix
    │   │       │   │   └── window-rules.nix
    │   │       │   ├── niri.nix
    │   │       │   └── settings.nix
    │   │       └── waybar
    │   │           ├── modules
    │   │           │   ├── bluetooth.nix
    │   │           │   ├── clock.nix
    │   │           │   ├── logo.nix
    │   │           │   ├── mpris.nix
    │   │           │   ├── network.nix
    │   │           │   ├── pulseaudio.nix
    │   │           │   ├── quicklaunch1.nix
    │   │           │   ├── quicklaunch2.nix
    │   │           │   ├── quicklaunch3.nix
    │   │           │   ├── style.nix
    │   │           │   ├── systray.nix
    │   │           │   ├── tlp.nix
    │   │           │   ├── vpn.nix
    │   │           │   ├── vpn-travail.nix
    │   │           │   ├── window.nix
    │   │           │   └── workspaces.nix
    │   │           ├── theme.nix
    │   │           ├── waybar.nix
    │   │           └── waybar_work.nix
    │   ├── packages
    │   │   ├── others
    │   │   │   ├── btop.nix
    │   │   │   ├── firefox.nix
    │   │   │   ├── keepass.nix
    │   │   │   ├── mpv.nix
    │   │   │   ├── obs.nix
    │   │   │   ├── thunderbird.nix
    │   │   │   ├── torrent.nix
    │   │   │   ├── zathura.nix
    │   │   │   └── zen
    │   │   │       ├── README.md
    │   │   │       ├── zen_extensions.nix
    │   │   │       ├── zen.nix
    │   │   │       ├── zen_policies.nix
    │   │   │       └── zen_preferences.nix
    │   │   ├── packagesLight.nix
    │   │   └── packages.nix
    │   └── system
    │       ├── emailAccounts_home.nix
    │       ├── emailAccounts_laptop.nix
    │       ├── git.nix
    │       ├── security.nix
    │       ├── vpnOpenconnect.nix
    │       └── webdav.nix
    ├── externalDotfiles.nix
    ├── home-laptop.nix
    ├── home.nix
    ├── README.md
    └── shared.nix
```
