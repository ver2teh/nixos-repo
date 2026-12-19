# Raccourcis GLOBAUX, regroupés par préfixe (<leader> = espace) :
#
#   <leader>f   Find     (telescope)
#   <leader>g   Git      (neogit + actions sur les hunks)
#   <leader>c   Code     (LSP, format, diagnostics)
#   <leader>t   Toggle   (orthographe, inlay hints)
#   <leader>e   Explorateur (oil, aussi sur "-")
#
# Navigation entre fenêtres : <C-h/j/k/l>, gérée par tmux-navigator.
# Raccourcis LOCAUX (par type de fichier, <localleader> = ",") : voir ftplugins.nix.
{ ... }:
let
  mk = mode: key: action: desc: {
    inherit mode key action;
    options.desc = desc;
  };
  n = mk "n";
  cmd = c: "<cmd>${c}<cr>";
  lua = code: { __raw = code; };

  arrows = [
    {
      key = "left";
      dir = "h";
    }
    {
      key = "right";
      dir = "l";
    }
    {
      key = "up";
      dir = "k";
    }
    {
      key = "down";
      dir = "j";
    }
  ];
in
{
  programs.nixvim = {
    keymaps = [
      # ── Général ───────────────────────────────────────────────
      {
        mode = [
          "n"
          "x"
        ];
        key = "j";
        action = "v:count == 0 ? 'gj' : 'j'";
        options = {
          expr = true;
          silent = true;
        };
      }
      {
        mode = [
          "n"
          "x"
        ];
        key = "k";
        action = "v:count == 0 ? 'gk' : 'k'";
        options = {
          expr = true;
          silent = true;
        };
      }
      (n "<Esc>" (cmd "nohlsearch") "Effacer la surbrillance de recherche")
      (mk "t" "<Esc><Esc>" "<C-\\><C-n>" "Quitter le mode terminal")
      # autocorrect
      (mk "i" "<A-m>" "<c-g>u<Esc>[s1z=`]a<c-g>u" "Corriger la dernière faute (1re suggestion)")
      # ── Fichiers ──────────────────────────────────────────────
      (n "-" (cmd "Oil") "Dossier parent (oil)")
      (n "<leader>n" (cmd "Oil") "Explorateur (oil)")

      # ── Find (telescope) ──────────────────────────────────────
      (n "<leader>ff" (cmd "Telescope find_files") "Fichiers")
      (n "<leader>fg" (cmd "Telescope live_grep") "Grep")
      (n "<leader>fb" (cmd "Telescope buffers") "Buffers")
      (n "<leader>fh" (cmd "Telescope help_tags") "Aide")
      (n "<leader>fd" (cmd "Telescope diagnostics") "Diagnostics")
      (n "<leader>fr" (cmd "Telescope lsp_references") "Références LSP")
      (n "<leader>fs" (cmd "Telescope lsp_document_symbols") "Symboles du document")

      # ── Git ───────────────────────────────────────────────────
      (n "<leader>gg" (cmd "Neogit") "Neogit")
      (n "<leader>gs" (lua ''function() require("gitsigns").stage_hunk() end'') "Stage hunk")
      (n "<leader>gr" (lua ''function() require("gitsigns").reset_hunk() end'') "Reset hunk")
      (n "<leader>gp" (lua ''function() require("gitsigns").preview_hunk() end'') "Preview hunk")
      (n "<leader>gb" (lua ''function() require("gitsigns").blame_line({ full = true }) end'')
        "Blame de la ligne"
      )
      (mk "v" "<leader>gs" (lua ''
        function() require("gitsigns").stage_hunk({ vim.fn.line("."), vim.fn.line("v") }) end
      '') "Stage la sélection")
      (mk "v" "<leader>gr" (lua ''
        function() require("gitsigns").reset_hunk({ vim.fn.line("."), vim.fn.line("v") }) end
      '') "Reset la sélection")
      (n "]c" (lua ''
        function()
          if vim.wo.diff then vim.cmd.normal({ "]c", bang = true })
          else require("gitsigns").nav_hunk("next") end
        end
      '') "Hunk suivant")
      (n "[c" (lua ''
        function()
          if vim.wo.diff then vim.cmd.normal({ "[c", bang = true })
          else require("gitsigns").nav_hunk("prev") end
        end
      '') "Hunk précédent")

      # ── Code ──────────────────────────────────────────────────
      (mk [ "n" "v" ] "<leader>cf" (lua ''
        function() require("conform").format({ async = true, lsp_format = "fallback" }) end
      '') "Formater")
      (n "<leader>cq" (lua "vim.diagnostic.setloclist") "Diagnostics → loclist")
      (n "[d" (lua "function() vim.diagnostic.jump({ count = -1, float = true }) end")
        "Diagnostic précédent"
      )
      (n "]d" (lua "function() vim.diagnostic.jump({ count = 1, float = true }) end")
        "Diagnostic suivant"
      )

      # ── Toggle ────────────────────────────────────────────────
      (n "<leader>ts" (lua ''
        function()
          vim.wo.spell = not vim.wo.spell
          vim.notify("Spell : " .. (vim.wo.spell and "ON" or "OFF"))
        end
      '') "Correcteur orthographique")
      (n "<leader>tl" (lua ''
        function()
          vim.o.spelllang = vim.o.spelllang == "fr" and "en" or "fr"
          vim.wo.spell = true
          vim.notify("Spelllang : " .. vim.o.spelllang)
        end
      '') "Langue du correcteur (FR/EN)")
      (n "<leader>th" (lua ''
        function()
          local b = { bufnr = 0 }
          vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled(b), b)
        end
      '') "Inlay hints")
    ]
    # flèches désactivées en normal
    ++ map (a: n "<${a.key}>" (cmd "echo 'Utilise ${a.dir} !'") "Flèche désactivée") arrows;

    # Raccourcis LSP (locaux au buffer, posés à l'attache du serveur)
    plugins.lsp.keymaps.lspBuf = {
      gd = {
        action = "definition";
        desc = "Aller à la définition";
      };
      gD = {
        action = "declaration";
        desc = "Aller à la déclaration";
      };
      gr = {
        action = "references";
        desc = "Références";
      };
      gI = {
        action = "implementation";
        desc = "Implémentation";
      };
      K = {
        action = "hover";
        desc = "Documentation";
      };
      "<leader>cr" = {
        action = "rename";
        desc = "Renommer";
      };
      "<leader>ca" = {
        action = "code_action";
        desc = "Code action";
      };
    };
  };
}
