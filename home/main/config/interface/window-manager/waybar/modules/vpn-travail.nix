# WARNING:
# Les commandes (sudo travail-vpn / travail-vpn-stop) sont définies dans
# hosts/common/services/vpn_travail.nix, qui les autorise sans mot de passe.
{ config, pkgs, ... }:
let
  theme = import ../theme.nix { inherit config pkgs; };
  inherit (theme) icons bubble;

  label = "VPN 󰑴"; # texte affiché dans la barre
  # chemins absolus : le PATH du service waybar ne contient pas /run/wrappers (sudo)
  sudo = "/run/wrappers/bin/sudo";
  connect = "/run/current-system/sw/bin/travail-vpn";
  disconnect = "/run/current-system/sw/bin/travail-vpn-stop";
  pgrep = "${pkgs.procps}/bin/pgrep";
  setsid = "${pkgs.util-linux}/bin/setsid";

  vpnStatus = pkgs.writeShellScript "waybar-vpn-travail-status" ''
    if ! ${pgrep} -x openconnect >/dev/null; then
      cls=disconnected; state=OFF; tip='VPN déconnecté\nClic : connecter\nLogs : $XDG_RUNTIME_DIR/travail-vpn.log'
    elif [ -n "$(ls -d /sys/class/net/tun* 2>/dev/null)" ]; then
      cls=connected; state=ON; tip='VPN connecté\nClic : déconnecter'
    else
      cls=connecting; state='…'; tip='Connexion en cours…'
    fi
    printf '{"text":"${icons.vpn} ${label} %s","tooltip":"%s","class":"%s"}\n' "$state" "$tip" "$cls"
  '';

  vpnToggle = pkgs.writeShellScript "waybar-vpn-travail-toggle" ''
    log="''${XDG_RUNTIME_DIR:-/tmp}/travail-vpn.log"
    if ${pgrep} -x openconnect >/dev/null; then
      ${sudo} -n ${disconnect}
    else
      ${setsid} -f ${sudo} -n ${connect} >"$log" 2>&1
    fi
  '';
in
{
  programs.waybar.settings.mainBar."custom/vpn-travail" = {
    exec = "${vpnStatus}";
    return-type = "json";
    interval = 2;
    on-click = "${vpnToggle}";
    format = "{}";
  };

  programs.waybar.style = ''
    #custom-vpn-travail {
      margin: ${bubble.margin};
      padding: ${bubble.padY} ${bubble.padX};
      background-color: @surface_container;
      border-radius: ${bubble.radius};
      color: @secondary_fixed_dim;
    }
    #custom-vpn-travail.connected    { color: @success; }
    #custom-vpn-travail.connecting   { color: @warning; }
    #custom-vpn-travail.disconnected { color: @error_container; }
  '';
}
