{ pkgs, ... }:
let
  markdown-plus = pkgs.vimUtils.buildVimPlugin {
    pname = "markdown-plus.nvim";
    version = "2.0.0";
    src = pkgs.fetchFromGitHub {
      owner = "YousefHadder";
      repo = "markdown-plus.nvim";
      rev = "v2.0.0";
      hash = "sha256-ovVbPXRmiY5hWgkCNCgW/zYdg/l3Fq4A/rXPHDYdu7U=";
    };
    doCheck = false;
  };
in
{
  programs.nixvim = {
    extraPlugins = [ markdown-plus ];

    extraConfigLua = ''
      require("markdown-plus").setup({})

      -- Tab / S-Tab sont réservés à UltiSnips : on retire les mappings de
      -- markdown-plus (indentation de liste) posés dans les buffers markdown.
      vim.api.nvim_create_autocmd("FileType", {
        pattern = { "markdown", "rmd" },
        callback = function(ev)
          vim.schedule(function()
            pcall(vim.keymap.del, "i", "<Tab>", { buffer = ev.buf })
            pcall(vim.keymap.del, "i", "<S-Tab>", { buffer = ev.buf })
          end)
        end,
      })
    '';

    plugins.render-markdown = {
      enable = true;
      # latex2text (pylatexenc) : voir config/packages.nix
      settings.latex = {
        enabled = false;
        converter = [
          "utftex"
          "latex2text"
        ];
      };
    };
  };
}
