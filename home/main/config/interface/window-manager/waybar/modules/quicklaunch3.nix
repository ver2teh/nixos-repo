{ config, pkgs, ... }:
let
  theme = import ../theme.nix { inherit config pkgs; };
  inherit (theme) icons;
in
{
  programs.waybar = {
    settings.mainBar = {
      "group/quicklaunch3" = {
        orientation = "horizontal";
        drawer = {
          transition-duration = 400;
          transition-left-to-right = true;
        };
        modules = [
          "custom/gimp"
          "custom/inkscape"
          "custom/libreoffice"
        ];
      };
      "custom/gimp" = {
        format = icons.gimp;
        on-click = "gimp";
        tooltip-format = "Gimp";
      };
      "custom/inkscape" = {
        format = icons.inkscape;
        on-click = "inkscape";
        tooltip-format = "Inkscape";
      };
      "custom/libreoffice" = {
        format = icons.libreoffice;
        on-click = "libreoffice";
        tooltip-format = "LibreOffice";
      };
      "custom/zotero" = {
        format = icons.zotero;
        on-click = "zotero";
        tooltip-format = "Zotero";
      };
    };
  };
}
