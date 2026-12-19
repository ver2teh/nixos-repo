{
  programs.waybar = {
    settings.mainBar = {
      mpris = {
        format = "{player_icon} {artist} — {title}";
        format-paused = "󰏤 {artist} — {title}";
        format-stopped = "";

        max-length = 40;

        player-icons = {
          spotify = "";
          firefox = "󰈹";
          chromium = "";
          default = "󰎆";
        };

        status-icons = {
          paused = "󰏤";
          playing = "󰐊";
          stopped = "󰏤";
        };

        tooltip-format = "{player}: {artist} — {title}";
        tooltip-format-paused = "En pause — {artist} — {title}";

        on-click = "playerctl play-pause";
        on-click-right = "playerctl next";
      };
    };
  };
}
