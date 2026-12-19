{ config, ... }:
{
  programs.kitty = {
    enable = true;
    shellIntegration.enableZshIntegration = true;
    settings = {
      confirm_os_window_close = 0;
      enable_audio_bell = false;
      window_padding_width = 6;
      hide_window_decorations = "yes";
      scrollback_lines = 10000;
      cursor_shape = "beam";
      cursor_blink_interval = 0;
      allow_remote_control = "yes";
      dynamic_background_opacity = "yes";
      # cursor
      cursor_trail = 3;
      cursor_trail_decay = "0.05 0.15";
      cursor_trail_start_threshold = 4;
      cursor_shape_unfocused = "hollow";
    };
  };
}
