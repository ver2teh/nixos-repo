{ config, pkgs, ... }:
let
  theme = import ../theme.nix { inherit config pkgs; };
  inherit (theme) icons;
in
{
  programs.waybar = {
    settings.mainBar = {
      "custom/logo" = {
        format = icons.logo;

        tooltip = false;

        on-click = ''
          kitty \
            --class kitty-fetch \
            --title "NixOS fetch" \
            --override initial_window_width=900 \
            --override initial_window_height=500 \
            sh -lc 'fetch; exec $SHELL'
        '';
      };
    };
  };
}
