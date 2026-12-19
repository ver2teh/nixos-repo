# raccourcis globaux ("-", <leader>e) : config/keymaps.nix
# Ci-dessous : raccourcis internes au buffer oil.
{ ... }:
{
  programs.nixvim.plugins.oil = {
    enable = true;
    settings = {
      default_file_explorer = true;
      columns = [
        "icon"
        "size"
        "mtime"
      ];
      buf_options = {
        buflisted = false;
        bufhidden = "hide";
      };
      view_options = {
        show_hidden = true;
        natural_order = true;
      };
      delete_to_trash = true;
      lsp_file_method.autosave_changes = true;
      keymaps = {
        "q" = "actions.close";
        # <C-h>/<C-l> (défauts d'oil) masquaient la navigation tmux-navigator
        "<C-h>" = false;
        "<C-l>" = false;
        "<C-x>" = "actions.select_split";
        "<C-v>" = "actions.select_vsplit";
      };
    };
  };
}
