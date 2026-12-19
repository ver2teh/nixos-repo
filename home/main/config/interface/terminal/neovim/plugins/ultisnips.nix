{ pkgs, ... }:
{
  programs.nixvim = {
    withPython3 = true;

    extraPlugins = with pkgs.vimPlugins; [
      ultisnips
      vim-snippets
      cmp-nvim-ultisnips
    ];

    globals = {
      UltiSnipsExpandTrigger = "<Tab>";
      UltiSnipsJumpForwardTrigger = "<Tab>";
      UltiSnipsJumpBackwardTrigger = "<S-Tab>";
      UltiSnipsEditSplit = "vertical";
    };
  };
}
