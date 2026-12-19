{ pkgs, ... }:
{
  # =============================================================
  # IMPORTS
  # =============================================================

  imports = [
    ./modules/logo.nix
    ./modules/quicklaunch1.nix
    ./modules/quicklaunch2.nix
    ./modules/quicklaunch3.nix
    ./modules/tlp.nix
    ./modules/window.nix
    ./modules/vpn.nix
    ./modules/vpn-travail.nix
    ./modules/pulseaudio.nix
    ./modules/bluetooth.nix
    ./modules/network.nix
    ./modules/clock.nix
    ./modules/systray.nix
    ./modules/style.nix
    ./modules/mpris.nix
  ];
  home.packages = [
    pkgs.playerctl
    pkgs.pavucontrol
    pkgs.networkmanagerapplet
  ];
  # =============================================================
  # Program activation
  # =============================================================

  programs.waybar = {
    enable = true;
    systemd = {
      enable = true;
      target = [ "niri.service" ];
    };

    settings.mainBar = {
      layer = "top";
      height = 32;
      spacing = 6;

      # =============================================================
      # Modules
      # =============================================================

      modules-left = [
        "custom/logo"
        "group/quicklaunch1"
        "group/quicklaunch2"
        "group/quicklaunch3"
        "mpris"
      ];

      modules-center = [
        "custom/tlp"
        "niri/window"
        "custom/vpn"
        "custom/vpn-travail"
      ];

      modules-right = [
        "group/audio"
        "bluetooth"
        "network"
        "clock"
        "group/systray"
      ];
    };
  };
  systemd.user.services.waybar.Service.Environment = [ "LC_TIME=fr_FR.UTF-8" ];
}
