{
  programs.waybar = {
    settings.mainBar = {
      bluetooth = {
        format = "󰂯";
        format-connected = "󰂱";
        format-disabled = "󰂲";
        tooltip-format = "{controller_alias} {status}";
        tooltip-format-connected = "󰐻  {num_connections} connecté(s) :\n{device_enumerate}";
        tooltip-format-enumerate-connected-battery = "󰂱  {device_alias} (󰠠  {device_battery_percentage}%)";
        on-click = "blueman-manager";
        on-click-right = "rfkill toggle bluetooth";
      };
    };
  };
}
