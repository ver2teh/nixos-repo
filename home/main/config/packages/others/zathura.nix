{ pkgs, ... }:
{
  programs.zathura = {
    enable = true;
    options = {
      selection-clipboard = "clipboard";
      window-title-basename = true;
      recolor = false;
      adjust-open = "best-fit";
      scroll-step = 60;
    };
    mappings = {
      "<C-i>" = "recolor";
    };
    extraConfig = ''
      set synctex true
      set synctex-editor-command "nvim --headless -es --cmd \"VimtexInverseSearch %{line} '%{input}'\""
      set nohlsearch false
      # Tokyo Night (night) pour zathura

      set notification-error-bg       "#f7768e"
      set notification-error-fg       "#c0caf5"
      set notification-warning-bg     "#e0af68"
      set notification-warning-fg     "#1a1b26"
      set notification-bg             "#1a1b26"
      set notification-fg             "#c0caf5"

      set completion-bg               "#1a1b26"
      set completion-fg               "#a9b1d6"
      set completion-group-bg         "#16161e"
      set completion-group-fg         "#7aa2f7"
      set completion-highlight-bg     "#283457"
      set completion-highlight-fg     "#c0caf5"

      set index-bg                    "#1a1b26"
      set index-fg                    "#c0caf5"
      set index-active-bg             "#283457"
      set index-active-fg             "#c0caf5"

      set inputbar-bg                 "#16161e"
      set inputbar-fg                 "#c0caf5"
      set statusbar-bg                "#16161e"
      set statusbar-fg                "#a9b1d6"

      set highlight-color             "#e0af68"
      set highlight-active-color      "#9ece6a"

      set default-bg                  "#1a1b26"
      set default-fg                  "#c0caf5"

      set render-loading              true
      set render-loading-bg           "#1a1b26"
      set render-loading-fg           "#c0caf5"

      # Recolor mode (<C-r> pour activer)
      set recolor-lightcolor          "#1a1b26"
      set recolor-darkcolor           "#c0caf5"    
    '';
  };

  home.packages = with pkgs; [
    poppler-utils
  ];
}
