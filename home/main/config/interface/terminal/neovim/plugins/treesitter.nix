{ config, ... }:
{
  programs.nixvim.plugins = {
    treesitter = {
      enable = true;

      highlight.enable = true;
      indent.enable = true;
      folding.enable = true;

      grammarPackages = with config.programs.nixvim.plugins.treesitter.package.builtGrammars; [
        nix
        python
        lua
        latex
        bibtex
        markdown
        markdown_inline
        bash
        json
        yaml
        toml
        vim
        vimdoc
        regex
        query
        matlab
        gitcommit
        diff
        html
        css
        javascript
        typescript
      ];
    };

    treesitter-textobjects.enable = true;
  };
}
