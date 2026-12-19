# Snippets UltiSnips (cherchés dans <rtp>/UltiSnips/<filetype>.snippets)
{ ... }:
{
  programs.nixvim = {
    extraFiles = {
      "UltiSnips/texmath.snippets".source = ../snippets/texmath.snippets;
      "UltiSnips/tex.snippets".source = ../snippets/tex.snippets;
      "UltiSnips/markdown.snippets".source = ../snippets/markdown.snippets;
      "UltiSnips/matlab.snippets".source = ../snippets/matlab.snippets;
      "UltiSnips/octave.snippets".text = "extends matlab\n";
    };

    # requis par les snippets "sympy" de tex.snippets (évaluation d'équations)
    extraPython3Packages = ps: [ ps.sympy ];

    # Contextes pour les snippets de maths (math(), comment(), env()) :
    #   .tex      -> treesitter (vimtex#syntax#in_mathzone() ne marche pas quand
    #                vimtex_syntax_enabled = 0)
    #   markdown  -> curseur dans $...$ ou $$...$$ (hors blocs de code)
    extraConfigLua = ''
      _G.tex_ctx = {}

      -- détection : curseur dans $...$ ou $$...$$ (hors blocs de code)
      local function md_math()
        local row, col = unpack(vim.api.nvim_win_get_cursor(0))
        local lines = vim.api.nvim_buf_get_lines(0, 0, row, false)
        lines[#lines] = lines[#lines]:sub(1, col)
        local display, inline, fence = false, false, false
        for _, line in ipairs(lines) do
          if line:match("^%s*```") or line:match("^%s*~~~") then
            fence = not fence
          elseif not fence then
            inline = false
            local i = 1
            while i <= #line do
              local c = line:sub(i, i)
              if c == "\\" then
                i = i + 2
              elseif c == "$" then
                if line:sub(i + 1, i + 1) == "$" then
                  display = not display
                  i = i + 2
                else
                  if not display then inline = not inline end
                  i = i + 1
                end
              else
                i = i + 1
              end
            end
          end
        end
        if fence then return 0 end
        return (display or inline) and 1 or 0
      end

      local function is_markdown()
        return vim.bo.filetype == "markdown" or vim.bo.filetype == "rmd"
      end

      local math_nodes = { inline_formula = true, displayed_equation = true, math_environment = true }

      local function node_at_cursor()
        local buf = vim.api.nvim_get_current_buf()
        local row, col = unpack(vim.api.nvim_win_get_cursor(0))
        local ok, parser = pcall(vim.treesitter.get_parser, buf, "latex")
        if not ok or not parser then return nil end
        parser:parse(true)
        return vim.treesitter.get_node({ bufnr = buf, pos = { row - 1, math.max(col - 1, 0) } })
      end

      -- 1 si le curseur est dans une formule (et pas dans un \text{})
      function _G.tex_ctx.math()
        if is_markdown() then return md_math() end
        local node = node_at_cursor()
        while node do
          local t = node:type()
          if t == "text_mode" then return 0 end
          if math_nodes[t] then return 1 end
          node = node:parent()
        end
        return 0
      end

      function _G.tex_ctx.comment()
        if is_markdown() then return 0 end
        local node = node_at_cursor()
        return (node and node:type() == "comment") and 1 or 0
      end

      -- 1 si le curseur est dans \begin{name} ... \end{name}
      function _G.tex_ctx.env(name)
        if is_markdown() then return 0 end
        local buf = vim.api.nvim_get_current_buf()
        local node = node_at_cursor()
        while node do
          local t = node:type()
          if t == "generic_environment" or t == "math_environment" then
            local begin = node:field("begin")[1]
            local nm = begin and begin:field("name")[1]
            if nm then
              local txt = vim.treesitter.get_node_text(nm, buf):gsub("[{}%s]", "")
              if txt == name then return 1 end
            end
          end
          node = node:parent()
        end
        return 0
      end
    '';
  };
}
