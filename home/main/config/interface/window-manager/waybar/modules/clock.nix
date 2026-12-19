{
  programs.waybar = {
    settings.mainBar = {
      clock = {
        timezone = "Europe/Paris";
        locale = "fr_FR.UTF-8";
        format = "󰃱 <span size='13pt'>{:%H:%M}</span>";
        format-alt = "󰃱 <span size='13pt'>{:%d %B %Y}</span>";
        tooltip-format = "<tt><small>{calendar}</small></tt>";
      };
    };
  };
}
