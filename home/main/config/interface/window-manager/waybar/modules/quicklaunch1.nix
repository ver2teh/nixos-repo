{ config, pkgs, ... }:
let
  theme = import ../theme.nix { inherit config pkgs; };
  inherit (theme) icons;
in
{
  programs.waybar = {
    settings.mainBar = {
      "group/quicklaunch1" = {
        orientation = "horizontal";
        drawer = {
          transition-duration = 400;
          transition-left-to-right = true;
        };
        modules = [
          "custom/files"
          "custom/terminal"
          "custom/mail"
          "custom/browser"
        ];
      };
      "custom/files" = {
        format = icons.nautilus;
        on-click = "nautilus";
        tooltip-format = "Fichiers";
      };
      "custom/terminal" = {
        format = icons.kitty;
        on-click = "kitty";
        tooltip-format = "Kitty";
      };
      "custom/mail" = {
        format = icons.thunderbird;
        on-click = "thunderbird";
        tooltip-format = "Thunderbird";
      };
      "custom/browser" = {
        format = icons.zen-beta;
        on-click = "zen-beta";
        tooltip-format = "Zen Browser";
      };
    };
  };
}
