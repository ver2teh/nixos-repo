{
  programs.waybar = {
    settings.mainBar = {
      network = {
        format-wifi = "{icon}";
        format-ethernet = "";
        format-disconnected = "󰤣";
        format-disabled = "󰤮";
        format-icons = [
          "󰤯"
          "󰤟"
          "󰤢"
          "󰤥"
          "󰤨"
        ];
        tooltip-format-disconnected = "Aucune connexion";
        tooltip-format-disabled = "Wi-Fi désactivé";
        tooltip-format-wifi = "󱄙 {essid} ({signalStrength}%)󰐻  Freq: {frequency}GHz\n  {bandwidthDownBytes}   {bandwidthUpBytes}";
        tooltip-format-ethernet = "󰈀 {ifname} (connecté)\n  {bandwidthDownBytes}   {bandwidthUpBytes}";
        tooltip-format-linked = "󱘖 {ifname}: No IP Address";
        on-click = "nm-connection-editor";
        on-click-right = "kitty --title nmtui -e nmtui";
        on-scroll-up = "nmcli radio wifi on";
        on-scroll-down = "nmcli radio wifi off";
      };
    };
  };
}
