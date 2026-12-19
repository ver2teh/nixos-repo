{ config, ... }:
let
  dots = "${config.home.homeDirectory}/nixos-config/dotfiles";
  link = config.lib.file.mkOutOfStoreSymlink;
in
{
  xdg.configFile = {
    "inkscape/templates".source = link "${dots}/inkscape/templates";
    "inkscape/palettes".source = link "${dots}/inkscape/palettes";
    "rofi".source = link "${dots}/rofi";
  };
}
