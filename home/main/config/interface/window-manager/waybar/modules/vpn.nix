{ config, pkgs, ... }:
let
  theme = import ../theme.nix { inherit config pkgs; };
  inherit (theme) icons bubble;

  vpnStatus = pkgs.writeShellScript "waybar-vpn-status" ''
    st="$(mullvad status 2>/dev/null | head -n1)"
    case "$st" in
      Connected*)
        printf '{"text":"${icons.vpn} VPN","tooltip":"%s\\nClic : déconnecter","class":"connected"}\n' "$st"
        ;;
      Connecting*)
        printf '{"text":"${icons.vpn} VPN","tooltip":"%s","class":"connecting"}\n' "$st"
        ;;
      *)
        printf '{"text":"${icons.vpn} VPN","tooltip":"%s\\nClic : connecter","class":"disconnected"}\n' "$st"
        ;;
    esac
  '';

  vpnToggle = pkgs.writeShellScript "waybar-vpn-toggle" ''
    st="$(mullvad status 2>/dev/null | head -n1)"
    case "$st" in
      Connected*|Connecting*) mullvad disconnect ;;
      *) mullvad connect ;;
    esac
  '';
in
{
  programs.waybar.settings.mainBar."custom/vpn" = {
    exec = "${vpnStatus}";
    return-type = "json";
    interval = 10;
    on-click = "${vpnToggle}";
    on-click-right = "mullvad-vpn &";
    format = "{}";
  };

  programs.waybar.style = ''
    #custom-vpn {
      margin: ${bubble.margin};
      padding: ${bubble.padY} ${bubble.padX};
      background-color: @surface_container;
      border-radius: ${bubble.radius};
      color: @secondary_fixed_dim;
    }
    #custom-vpn.connected    { color: @success; }
    #custom-vpn.connecting   { color: @warning; }
    #custom-vpn.disconnected { color: @error_container; }
  '';
}
