# raccourcis : config/keymaps.nix (section Find)
{ ... }:
{
  programs.nixvim.plugins.telescope = {
    enable = true;
    extensions = {
      fzf-native.enable = true;
      ui-select.enable = true;
    };
    settings.defaults = {
      layout_strategy = "horizontal";
      sorting_strategy = "ascending";
      color_devicons = true;
      file_ignore_patterns = [
        "^.git/"
        "^result/"
        "^%.direnv/"
      ];
      vimgrep_arguments = [
        "rg"
        "-L"
        "--color=never"
        "--no-heading"
        "--with-filename"
        "--line-number"
        "--column"
        "--smart-case"
      ];
    };
  };
}
