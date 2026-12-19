{ pkgs, lib, ... }:
{
  programs.zsh = {
    enable = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    enableCompletion = true;

    history = {
      size = 50000;
      save = 50000;
      ignoreDups = true;
      ignoreSpace = true;
      share = true;
      extended = true;
    };

    shellAliases = {
      ls = "ls --color=auto";
      ll = "ls -lh";
      la = "ls -lah";
      grep = "grep --color=auto";
      v = "nvim";
      t = "tmux attach || tmux new";
      lg = "lazygit";
    };

    oh-my-zsh = {
      enable = true;
      theme = "robbyrussell";
      plugins = [
        "git"
        "sudo"
        "tmux"
      ];
    };

    initContent = lib.mkOrder 1000 ''
      if [[ -z "$TMUX" && -o interactive && -z "$VSCODE_INJECTION" ]]; then
        tmux attach -t main 2>/dev/null || tmux new -s main
      fi

      setopt CORRECT
    '';
  };
  # boosted utils
  programs.eza = {
    enable = true;
    icons = "auto";
    git = true;
    enableZshIntegration = true; # crée les alias ls, ll, la, lt, lla
  };

  programs.bat.enable = true;
  programs.ripgrep.enable = true;
  programs.fd.enable = true;

  programs.zoxide = {
    enable = true;
    enableZshIntegration = true;
  };

  programs.fzf = {
    enable = true;
    enableZshIntegration = true; # Ctrl-R, Ctrl-T, Alt-C
  };

  home.packages = with pkgs; [
    dust
    duf
    procs
    sd
  ];

  programs.zsh.shellAliases = {
    cat = "bat --paging=never";
  };
}
