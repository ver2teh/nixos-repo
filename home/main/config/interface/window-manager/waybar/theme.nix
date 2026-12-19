{ config, ... }:
let
  sc = config.lib.stylix.colors.withHashtag;
in
rec {
  colors = ''
    @define-color background                ${sc.base00};
    @define-color surface_container         ${sc.base00};
    @define-color surface_container_high    ${sc.base02};
    @define-color surface_container_highest ${sc.base03};
    @define-color on_background             ${sc.base05};
    @define-color secondary_fixed_dim       ${sc.base04};
    @define-color primary                   ${sc.base0D};
    @define-color on_primary                ${sc.base00};
    @define-color tertiary                  ${sc.base0E};
    @define-color outline_variant           ${sc.base03};
    @define-color error_container           ${sc.base08};
    @define-color success                   ${sc.base0B};
    @define-color warning                   ${sc.base0A};
  '';

  bubble = {
    radius = "20px";
    radiusInner = "16px";
    padY = "6px";
    padX = "14px";
    padXSmall = "6px";
    margin = "4px 5px";
  };

  icons = {
    logo = "󱄅";
    kitty = "";
    libreoffice = "";
    zen-beta = "";
    steam = "";
    zotero = "";
    signal = "";
    mpv = "";
    thunderbird = "";
    vesktop = "";
    firefox = "";
    inkscape = "";
    kdeconnect = "";
    gimp = "";
    nautilus = "󱂵";
    btop = "";
    zathura = "󰈦";
    gwenview = "󰋩";
    mattermost = "";
    yazi = "󱂵";
    blueman-manager = "";
    pavucontrol = "";
    nm-connection-editor = "";

    wsDefault = "󰊠";
    wsFocused = "󰮯";
    wsUrgent = "󰧵";
    wsEmpty = "";
    wsWindowDefault = "󰘧";

    vpn = "󰖂";
    tlpPerformance = "󰓅";
    tlpBalanced = "󰶘";
    tlpPowerSaver = "";
    trayToggle = "󰂚";
  };

  appColors = {
    terminal = "#a6e3a1";
    files = "#f9e2af";
    mail = "#89b4fa";
    browser = "#cba6f7";
    steam = "#cba6f7";
    discord = "#89b4fa";
    gimp = "#f9e2af";
    inkscape = "#fab387";
    libreoffice = "#ff6f4c";
  };
}
