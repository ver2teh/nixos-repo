{ pkgs, ... }:
{
  home.packages = with pkgs; [
    # --- Bureautique ---
    libreoffice-stable
    zotero
    pandoc
    # --- Communication ---
    signal-desktop
    mattermost-desktop
    protonmail-bridge
    vesktop
    # --- Multimédia ---
    gimp
    inkscape
    nomacs
    imagemagick
    librsvg
    streamlink
    # --- Maths ---
    gnuplot
    paraview
    # --- Fichiers
    nautilus
    # --- Others
    ncpamixer
    ffmpeg
    fetch
    fastfetch
    pkg-config
    mullvad-vpn
    rofi
    calibre
    # --- Themes
    nwg-look
    papirus-icon-theme
    bibata-cursors
  ];
}
