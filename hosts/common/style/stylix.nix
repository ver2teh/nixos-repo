{ pkgs, ... }:
{
  # style global
  stylix = {
    enable = true;
    opacity.terminal = 0.8;
    overlays.enable = false;
    #targets.gtksourceview.enable = false;
    #targets.nixvim.enable = false;
    #base16Scheme = "${pkgs.base16-schemes}/share/themes/github-dark.yaml";
    #base16Scheme = "${pkgs.base16-schemes}/share/themes/tokyo-night-dark.yaml";
    #base16Scheme = "${pkgs.base16-schemes}/share/themes/kanagawa.yaml";
    base16Scheme = "${pkgs.base16-schemes}/share/themes/catppuccin-macchiato.yaml";
    #base16Scheme = "${pkgs.base16-schemes}/share/themes/phd.yaml";
    #base16Scheme = "${pkgs.base16-schemes}/share/themes/rebecca.yaml";
    #base16Scheme = "${pkgs.base16-schemes}/share/themes/stella.yaml";
    #base16Scheme = "${pkgs.base16-schemes}/share/themes/oceanicnext.yaml";
    #base16Scheme = "${pkgs.base16-schemes}/share/themes/material-palenight.yaml";
    #base16Scheme = "${pkgs.base16-schemes}/share/themes/moonlight.yaml";
    image = ../../../dotfiles/wallpaper/nix-wallpaper.png;
    polarity = "dark";

    icons = {
      enable = true;
      package = pkgs.papirus-icon-theme;
      dark = "Papirus-Dark";
      light = "Papirus-Light";
    };
    cursor = {
      package = pkgs.bibata-cursors;
      name = "Bibata-Modern-Ice";
      size = 24;
    };
    fonts = {
      monospace = {
        package = pkgs.nerd-fonts.jetbrains-mono;
        name = "JetBrainsMono Nerd Font";
      };
      sansSerif = {
        package = pkgs.texlivePackages.luciole;
        name = "Luciole";
      };
      serif = {
        package = pkgs.liberation_ttf;
        name = "Liberation";
      };
      emoji = {
        package = pkgs.noto-fonts-color-emoji;
        name = "Noto Color Emoji";
      };
      sizes = {
        applications = 11;
        terminal = 12;
      };
    };
  };
}
