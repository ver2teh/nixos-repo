{ ... }:
{
  programs.nixvim.plugins.conform-nvim = {
    enable = true;
    settings = {
      formatters_by_ft = {
        nix = [ "nixfmt" ];
        lua = [ "stylua" ];
        sh = [ "shfmt" ];
        markdown = [ "prettier" ];
        tex = [ "latexindent" ];
        matlab = [ "mh_style" ];
        octave = [ "mh_style" ];
        python = [
          "ruff_fix"
          "ruff_format"
        ];
      };
      format_on_save = {
        lsp_format = "fallback";
        timeout_ms = 2000;
      };
      formatters.latexindent.prepend_args = [ "-m" ];
      formatters.prettier.prepend_args = [
        "--tab-width"
        "4"
      ];
    };
  };
}
