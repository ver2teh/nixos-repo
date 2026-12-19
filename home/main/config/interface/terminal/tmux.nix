{ pkgs, ... }:
{
  programs.tmux = {
    shell = "${pkgs.zsh}/bin/zsh";
    enable = true;
    clock24 = true;
    baseIndex = 1;
    escapeTime = 0;
    historyLimit = 50000;
    keyMode = "vi";
    mouse = true;
    terminal = "tmux-256color";
    focusEvents = true;
    shortcut = "b";

    plugins = with pkgs.tmuxPlugins; [
      cpu
      sensible
      yank
      vim-tmux-navigator
      {
        plugin = resurrect;
        extraConfig = ''
          set -g @resurrect-strategy-nvim 'session'
          set -g @resurrect-capture-pane-contents 'on'
        '';
      }
      {
        plugin = continuum;
        extraConfig = ''
          set -g @continuum-save-interval '15'
        '';
      }
    ];

    extraConfig = ''
      # renuméroter les fenêtres quand l'une d'elles est fermée
      set -g renumber-windows on

      bind | split-window -h -c "#{pane_current_path}"
      bind - split-window -v -c "#{pane_current_path}"
      unbind '"'
      unbind %

      bind c new-window -c "#{pane_current_path}"

      bind -r h resize-pane -L 5
      bind -r l resize-pane -R 5
      bind -r j resize-pane -D 5
      bind -r k resize-pane -U 5

      bind -r H swap-pane -t '{left-of}'
      bind -r L swap-pane -t '{right-of}'
      bind -r J swap-pane -t '{down-of}'
      bind -r K swap-pane -t '{up-of}'

      bind r source-file ~/.config/tmux/tmux.conf \; display-message "tmux config rechargée"

      set -g status-position top

      # barre de statut (remplace les modules catppuccin)
      set -g status-left ""
      set -g status-left-length 150
      set -g status-right-length 150
      set -g status-right " #{pane_current_command}  CPU #{cpu_percentage}  RAM #{ram_percentage}  #S  #(uptime -p | sed 's/^up //') "

      # forcé APRÈS le theming stylix pour préserver la transparence kitty
      set -g window-style 'bg=default'
      set -g window-active-style 'bg=default'
      set -g status-style 'bg=default'
      set -ga terminal-overrides ',*:Tc'
    '';
  };
}
