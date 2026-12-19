{ config, pkgs, ... }:
let
  theme = import ../theme.nix { inherit config pkgs; };
  inherit (theme) icons;
in
{
  programs.waybar = {
    settings.mainBar = {
      "group/quicklaunch2" = {
        orientation = "horizontal";
        drawer = {
          transition-duration = 400;
          transition-left-to-right = true;
        };
        modules = [
          "custom/steam"
          "custom/discord"
        ];
      };
      "custom/steam" = {
        format = icons.steam;
        on-click = "steam";
        tooltip-format = "Steam";
      };
      "custom/discord" = {
        format = icons.vesktop;
        on-click = "vesktop";
        tooltip-format = "Discord";
      };
    };
  };
}
