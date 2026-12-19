{ config, pkgs, ... }:
let
  theme = import ../theme.nix { inherit config pkgs; };
  inherit (theme) icons;
in
{
  programs.waybar = {
    settings.mainBar = {
      "niri/workspaces" = {
        format = "{icon}";
        format-icons = {
          default = icons.wsDefault;
          focused = icons.wsFocused;
          active = icons.wsFocused;
          urgent = icons.wsUrgent;
          empty = icons.wsEmpty;
        };
        all-outputs = true;
        on-click = "activate";
      };
    };
  };
}
