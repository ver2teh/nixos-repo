{ config, pkgs, ... }:
let
  theme = import ../theme.nix { inherit config pkgs; };
  inherit (theme) appColors colors bubble;
in
{
  programs.waybar = {
    style = ''
        ${colors}
        * {
          margin: 0;
          padding: 0;
          min-height: 0px;
          border: none;
          border-radius: 0;
          font-family: "${config.stylix.fonts.monospace.name}";
          font-size: 16px;
        }

        window#waybar {
          background: transparent;
        }

        /* --- Pastille générique --- */
        #custom-logo,
        #custom-tlp,
        #custom-vpn,
        #quicklaunch1, #quicklaunch2, #quicklaunch3,
        #audio,
        #bluetooth,
        #network,
        #clock,
        #systray,
        #mpris {
          margin: ${bubble.margin};
          padding: ${bubble.padY} ${bubble.padX};
          background-color: @surface_container;
          border-radius: ${bubble.radius};
          color: @secondary_fixed_dim;
        }

        #custom-logo {
            min-width: 24px;
            margin: 4px 4px;
            padding: ${bubble.padY} ${bubble.padXSmall};
            background-color: @surface_container;
            border-radius: ${bubble.radius};
            color: @primary;
            font-size: 16px;
            min-width: 26px;
        }

        /* boutons dans les tiroirs : fond transparent, pastille du groupe visible */
        #quicklaunch1 button,
        #quicklaunch2 button,
        #quicklaunch3 button,
        #audio button {
          background: transparent;
          padding: 0 ${bubble.padXSmall};
        }

        #custom-tray-toggle {
          background: transparent;
          padding: 0 ${bubble.padXSmall};
        }

        /* --- Couleurs par appli  --- */
        #custom-terminal    { color: ${appColors.terminal}; padding: 0 10px; }
        #custom-files       { color: ${appColors.files}; padding: 0 10px; }
        #custom-mail        { color: ${appColors.mail}; padding: 0 10px; }
        #custom-browser     { color: ${appColors.browser}; padding: 0 10px; }
        #custom-steam       { color: ${appColors.steam}; padding: 0 10px; }
        #custom-discord     { color: ${appColors.discord}; padding: 0 10px; }
        #custom-gimp        { color: ${appColors.gimp}; padding: 0 10px; }
        #custom-inkscape    { color: ${appColors.inkscape}; padding: 0 10px; }
        #custom-libreoffice { color: ${appColors.libreoffice}; padding: 0 10px; }

        /* --- TLP : une couleur par profil --- */
        #custom-tlp {
            min-width: 26px;
        }
        #custom-tlp.performance { color: @warning; }
        #custom-tlp.balanced    { color: @primary; }
        #custom-tlp.power-saver { color: @success; }

        /* --- VPN : vert actif / rouge inactif, comme demandé --- */
        #custom-vpn.connected    { color: @success; }
        #custom-vpn.connecting   { color: @warning; }
        #custom-vpn.disconnected { color: @error_container; }

      /* --- MPRIS --- */
        #mpris {
          font-size: 13px;
          transition: all 0.3s cubic-bezier(0.25, 0.46, 0.45, 0.94);
        }
        /* couleur selon l'état de lecture */
        #mpris.playing { color: @success; }
        #mpris.paused  { color: @warning; }
        #mpris.stopped {
          min-width: 0;
          margin: 0;
          padding: 0;
          background-color: transparent;
          color: @outline_variant;
        }

        /* --- Workspaces --- */
        #workspaces {
          margin: ${bubble.margin};
          padding: 2px 4px;
          background-color: @surface_container;
          border-radius: ${bubble.radius};
        }
        #workspaces button {
          min-width: 0;
          padding: 4px 10px;
          margin: 0 2px;
          background: transparent;
          border-radius: ${bubble.radiusInner};
          box-shadow: none;
          color: @tertiary;
          transition: all 0.3s cubic-bezier(0.25, 0.46, 0.45, 0.94);
        }
        #workspaces button label {
          min-width: 18px;
          padding: 0;
          margin: 0;
        }
        #workspaces button.focused,
        #workspaces button.active {
          background-color: @primary;
          color: @on_primary;
        }
        #workspaces button:hover {
          background-color: @surface_container_highest;
          color: @primary;
        }
        #workspaces button.empty  { color: @outline_variant; }
        #workspaces button.urgent {
          background-color: @error_container;
          color: @on_primary;
        }

        #window {
          margin: ${bubble.margin};
          padding: ${bubble.padY} ${bubble.padX};
          background-color: @surface_container;
          border-radius: ${bubble.radius};
          color: @secondary_fixed_dim;
          font-size: 13px;
        }
        #window,
        #window * {
            font-size: 13px;
        }

        #tray { padding: 6px 10px; }
        #tray > .passive, #tray > .active, #tray > .needs-attention {
          -gtk-icon-effect: none;
        }

        /* --- Slider volume --- */
        #pulseaudio-slider {
          margin: ${bubble.margin};
          padding: 0 2px;
          background-color: transparent;
        }
        #pulseaudio-slider trough {
          min-height: 10px;
          min-width: 80px;
          border-radius: 10px;
          background-color: @outline_variant;
        }
        #pulseaudio-slider highlight {
          min-height: 10px;
          border-radius: 10px;
          background-color: @secondary_fixed_dim;
        }
        #pulseaudio-slider slider {
          min-height: 12px;
          min-width: 12px;
          margin: -2px 0;
          border-radius: 100%;
          background-color: @primary;
        }

        /* --- États --- */
        #network.disabled { color: @error_container; }
    '';
  };
}
