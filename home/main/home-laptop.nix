{ local, ... }:
{
  home.username = local.username;
  home.homeDirectory = "/home/${local.username}";
  home.stateVersion = "26.05";
  imports = [
    ./config/packages/packagesLight.nix
    ./shared.nix

    ./config/system/emailAccounts_laptop.nix
    ./config/interface/window-manager/waybar/waybar_work.nix

    # dotfiles
    ./externalDotfiles.nix
  ];

  home.pointerCursor.enable = true;

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

}
