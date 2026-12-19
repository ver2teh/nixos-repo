{ ... }:
{
  programs.nixvim.plugins.lsp = {
    enable = true;

    servers = {
      nixd = {
        enable = true;
        settings.nixpkgs.expr = "import <nixpkgs> { }";
      };
      # basedpyright pour les types/définitions, ruff pour le lint
      basedpyright.enable = true;
      ruff.enable = true;
      texlab = {
        enable = true;
        settings.texlab = {
          build.onSave = false; # vimtex gère la compilation
          chktex.onOpenAndSave = true;
        };
      };
      lua_ls = {
        enable = true;
        settings.telemetry.enable = false;
      };
      marksman.enable = true;
      bashls.enable = true;
    };

    onAttach = ''
      -- ruff + basedpyright : un seul hover
      if client.name == "ruff" then
        client.server_capabilities.hoverProvider = false
      end
      if client:supports_method("textDocument/inlayHint") then
        vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
      end
    '';
  };
}
