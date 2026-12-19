{ local, ... }:
{
  home.username = local.username;
  home.homeDirectory = "/home/${local.username}";
  home.stateVersion = "26.05";
  imports = [
    ./config/packages/packages.nix
    ./shared.nix

    ./config/system/emailAccounts_home.nix
    ./config/interface/window-manager/waybar/waybar.nix

    ./config/packages/others/obs.nix

    # dotfiles
    ./externalDotfiles.nix
  ];
  home.pointerCursor.enable = true;

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

}
