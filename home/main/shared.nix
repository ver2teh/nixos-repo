{ ... }:
{
  imports = [
    # programs
    # others
    ./config/packages/others/btop.nix
    ./config/packages/others/firefox.nix
    ./config/packages/others/mpv.nix
    ./config/packages/others/thunderbird.nix
    ./config/packages/others/zathura.nix
    ./config/packages/others/keepass.nix
    ./config/packages/others/zen/zen.nix
    # terminal
    ./config/interface/terminal/kitty.nix
    ./config/interface/terminal/tmux.nix
    ./config/interface/terminal/zsh.nix
    ./config/interface/terminal/neovim/neovim.nix
    # WM
    ./config/interface/window-manager/mako.nix
    ./config/interface/window-manager/niri/niri.nix
    # code
    ./config/code/texlive.nix
    # system
    ./config/system/git.nix
    ./config/system/webdav.nix
    ./config/system/security.nix
    ./config/system/vpnOpenconnect.nix
  ];
}
