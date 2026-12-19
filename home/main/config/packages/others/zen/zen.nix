# voir https://github.com/0xc000022070/zen-browser-flake#configuration-examples
{ inputs, ... }:
{
  imports = [
    inputs.zen-browser.homeModules.beta
    #./zen_extensions.nix
    #./zen_bookmarks.nix
    ./zen_policies.nix
    ./zen_preferences.nix
    #./zen_spaces.nix
  ];

  programs.zen-browser = {
    enable = true;
    setAsDefaultBrowser = true;
    profiles.default = { };
  };
  # stylix applique le thème (couleurs, polices) au profil "default"
  stylix.targets.zen-browser.profileNames = [ "default" ];

}
