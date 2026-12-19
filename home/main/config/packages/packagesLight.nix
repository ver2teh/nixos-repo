{ pkgs, ... }:
{
  home.packages = with pkgs; [
    # --- Bureautique
    libreoffice-stable
    zotero
    pandoc
    # --- Communication
    signal-desktop
    mattermost-desktop
    protonmail-bridge
    # --- Multimédia
    gimp
    inkscape
    nomacs
    imagemagick
    librsvg
    # --- Maths ---
    gnuplot
    # --- Fichiers
    nautilus
    # ---  Others
    fetch
    fastfetch
    pkg-config
    brightnessctl
    rofi
    libsecret
    sbctl
    # --- Themes
    nwg-look
    papirus-icon-theme
    bibata-cursors
  ];
}
