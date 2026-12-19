{ config, pkgs, ... }:
let
  theme = import ../theme.nix { inherit config pkgs; };
  inherit (theme) icons;
in
{
  programs.waybar = {
    settings.mainBar = {
      "group/systray" = {
        orientation = "horizontal";
        drawer = {
          transition-duration = 400;
          transition-left-to-right = false;
          click-to-reveal = true;
        };
        modules = [
          "custom/tray-toggle"
          "tray"
        ];
      };
      "custom/tray-toggle" = {
        format = icons.trayToggle;
        tooltip-format = "Afficher / masquer la zone de notification";
      };
      tray = {
        icon-size = 16;
        spacing = 10;
        show-passive-items = true;
      };
    };
  };
}
