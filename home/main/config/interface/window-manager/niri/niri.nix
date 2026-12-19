{ pkgs, inputs, ... }:
{
  programs.niri.package = inputs.niri.packages.${pkgs.stdenv.hostPlatform.system}.niri-unstable;
  imports = [
    ./settings.nix
  ];
  home.packages = with pkgs; [
    rofi
    kitty
    swaylock
    swaybg
    wireplumber
    brightnessctl
    xwayland-satellite
    wl-clipboard
    libnotify
  ];
}
