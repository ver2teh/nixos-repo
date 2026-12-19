# Binaires disponibles dans le PATH de neovim.
# (les serveurs LSP activés dans plugins/lsp.nix sont installés automatiquement par nixvim)
{ pkgs, ... }:
{
  programs.nixvim = {
    # en tête du PATH
    extraPackages = [
      pkgs.texliveFull # vimtex / latexmk / latexindent
      pkgs.python3Packages.pylatexenc # latex2text pour render-markdown
    ];

    # en fin de PATH : un devshell / direnv de projet garde la priorité
    extraPackagesAfter = with pkgs; [
      # formatters (plugins/conform-nvim.nix)
      nixfmt
      stylua
      ruff
      prettier
      shfmt
      python3Packages.miss-hit # mh_style (matlab / octave)

      # outils
      zathura # vimtex
      octave # <localleader>r sur .m
      ripgrep # telescope live_grep
      fd # telescope find_files
      tree-sitter # CLI treesitter
      # wl-clipboard # presse-papier sous Wayland
      # xclip        # presse-papier sous X11
    ];
  };
}
