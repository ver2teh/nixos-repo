# raccourci : <leader>gg (config/keymaps.nix)
{ ... }:
{
  programs.nixvim.plugins = {
    neogit.enable = true;
    diffview.enable = true; # utilisé par neogit pour les diffs
  };
}
