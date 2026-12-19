{ ... }:
{
  programs.nixvim = {
    plugins = {
      # requis par cmp-nvim-ultisnips (fournit le module "cmp")
      blink-compat.enable = true;

      blink-cmp = {
        enable = true;
        settings = {
          # <Tab> / <S-Tab> ne sont pas posés par blink : ils restent à UltiSnips
          keymap = {
            preset = "none";
            "<C-y>" = [
              "select_and_accept"
              "fallback"
            ];
            "<C-n>" = [
              "select_next"
              "fallback"
            ];
            "<C-p>" = [
              "select_prev"
              "fallback"
            ];
            "<C-space>" = [
              "show"
              "show_documentation"
              "hide_documentation"
            ];
            "<C-e>" = [
              "hide"
              "fallback"
            ];
            "<C-b>" = [
              "scroll_documentation_up"
              "fallback"
            ];
            "<C-f>" = [
              "scroll_documentation_down"
              "fallback"
            ];
            "<C-k>" = [
              "show_signature"
              "hide_signature"
              "fallback"
            ];
          };
          completion = {
            keyword.range = "full";
            trigger.show_on_keyword = true;
            list.selection = {
              preselect = true;
              # false : blink n'insère pas le texte de l'entrée avant validation
              auto_insert = false;
            };
            accept.auto_brackets.enabled = true;
            ghost_text.enabled = true;
          };
          signature = {
            enabled = true;
          };
          sources = {
            default = [
              "lsp"
              "path"
              "ultisnips"
              "buffer"
            ];
            providers.ultisnips = {
              name = "ultisnips";
              module = "blink.compat.source";
              score_offset = 90;
            };
          };
        };
      };
    };
  };
}
