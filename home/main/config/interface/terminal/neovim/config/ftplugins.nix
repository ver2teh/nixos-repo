# Raccourcis locaux (uniquement sur certains types de fichiers)
#   Activation ","
#   ,r    lancer le fichier courant   (python, matlab, octave)
#   ,l…   vimtex
#   ,lM   vimtex : fixer le fichier courant comme main (tex) (à réparer potentiellement)
{ ... }:
{
  programs.nixvim = {
    autoCmd = [
      # indentation markdown : 4 espaces (exigé par Python-Markdown / MkDocs pour les sous-listes)
      {
        event = "FileType";
        group = "user";
        pattern = "markdown";
        desc = "Markdown : indentation de 4 espaces";
        callback.__raw = ''
          function()
            vim.opt_local.shiftwidth = 4
            vim.opt_local.softtabstop = 4
            vim.opt_local.tabstop = 4
            vim.opt_local.expandtab = true
          end
        '';
      }
      # lancement python
      {
        event = "FileType";
        group = "user";
        pattern = "python";
        desc = "Python : ,r lance le fichier dans un terminal";
        callback.__raw = ''
          function(ev)
            vim.keymap.set("n", "<localleader>r", function()
              local file = vim.api.nvim_buf_get_name(0)
              local exe = vim.fn.executable("ipython") == 1 and "ipython" or "python3"
              local height = math.floor(vim.api.nvim_win_get_height(0) * 0.4)
              vim.cmd("below " .. height .. "split | term")
              local keys = vim.api.nvim_replace_termcodes(exe .. ' "' .. file .. '"<cr>', true, false, true)
              vim.api.nvim_feedkeys(keys, "t", false)
            end, { buffer = ev.buf, desc = "Lancer le fichier" })
          end
        '';
      }
      # lancement matlab/octave
      {
        event = "FileType";
        group = "user";
        pattern = [
          "matlab"
          "octave"
        ];
        desc = "Matlab/Octave : ,r lance le fichier avec octave";
        callback.__raw = ''
          function(ev)
            vim.keymap.set("n", "<localleader>r", function()
              vim.cmd("write")
              vim.cmd('!octave -qf "%:p"')
            end, { buffer = ev.buf, desc = "Lancer le fichier" })
          end
        '';
      }
      # fichier tex appliqué comme main
      {
        event = "FileType";
        group = "user";
        pattern = "tex";
        desc = "LaTeX : ,lM fixe le fichier courant comme main";
        callback.__raw = ''
          function(ev)
            vim.keymap.set("n", "<localleader>lM", function()
              vim.b.vimtex_main = vim.fn.expand("%:p")
              vim.b.vimtex = nil
              vim.fn["vimtex#init"]()
              vim.notify("VimTeX main → " .. vim.b.vimtex_main)
            end, { buffer = ev.buf, desc = "VimTeX : main = fichier courant" })
          end
        '';
      }
    ];
  };
}
