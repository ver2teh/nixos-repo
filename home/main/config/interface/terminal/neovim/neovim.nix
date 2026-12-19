# Point d'entrée.
#   - ajouter un plugin : créer plugins/<nom>.nix (importé automatiquement)
#   - tous les raccourcis : config/keymaps.nix (globaux) et config/ftplugins.nix (locaux)
{ pkgs, ... }:
{
  imports = [
    ./config/autocmds.nix
    ./config/colorscheme.nix
    ./config/extraplugins.nix
    ./config/ftplugins.nix
    ./config/keymaps.nix
    ./config/options.nix
    ./config/packages.nix
    ./config/plugins.nix
    ./config/snippets.nix
  ];

  programs.nixvim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;
    nixpkgs.source = pkgs.path;
  };

  # utilisé par oil (delete_to_trash)
  home.packages = [ pkgs.trash-cli ];
}
