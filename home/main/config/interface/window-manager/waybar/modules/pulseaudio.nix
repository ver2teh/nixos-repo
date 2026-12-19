{
  programs.waybar = {
    settings.mainBar = {
      "group/audio" = {
        orientation = "horizontal";
        drawer = {
          transition-duration = 400;
          transition-left-to-right = false;
        };
        modules = [
          "pulseaudio"
          "pulseaudio/slider"
          "pulseaudio#microphone"
        ];
      };
      pulseaudio = {
        format = "󰋋 {volume}%";
        format-muted = "MUTE";
        format-icons = {
          headphone = "󰋋";
          headset = "󰋋";
          hands-free = "󰋋";
          default = [
            ""
            ""
            ""
          ];
        };
        on-click = "pavucontrol";
        tooltip-format = "Sortie : {volume}%";
      };
      "pulseaudio#microphone" = {
        format = "{format_source}";
        format-source = "";
        format-source-muted = "";
        on-click = "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle";
        tooltip-format = "Micro : {source_volume}%";
      };
      "pulseaudio/slider" = {
        min = 0;
        max = 100;
        orientation = "horizontal";
      };
    };
  };
}
