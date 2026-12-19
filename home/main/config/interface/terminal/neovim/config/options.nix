# Options (vim.o.*), variables globales (vim.g.*) et diagnostics
{ ... }:
{
  programs.nixvim = {
    globals = {
      mapleader = " ";
      maplocalleader = ",";
      have_nerd_font = true;
    };

    clipboard.register = "unnamedplus";

    opts = {
      # affichage
      number = true;
      relativenumber = true;
      showmode = false;
      cursorline = true;
      signcolumn = "yes";
      scrolloff = 10;
      list = true;
      listchars = "tab:» ,trail:·,nbsp:␣";
      wrap = true;
      linebreak = true;
      breakindent = true;

      # fenêtres
      splitright = true;
      splitbelow = true;

      # indentation
      autoindent = true;
      expandtab = true;
      shiftwidth = 4;
      tabstop = 4;
      softtabstop = 4;

      # recherche
      ignorecase = true;
      smartcase = true;
      inccommand = "split"; # aperçu live de :s

      # divers
      undofile = true;
      confirm = true;
      spelllang = "fr";
      updatetime = 250;
      timeoutlen = 300;
      foldlevel = 99; # le reste du repli est géré par treesitter.nix
    };

    diagnostic.settings = {
      virtual_text = {
        prefix = "●";
        source = "if_many";
      };
      signs = true;
      underline = true;
      update_in_insert = false;
      severity_sort = true;
    };
  };
}
