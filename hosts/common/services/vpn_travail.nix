{
  config,
  pkgs,
  local,
  ...
}:
let
  authGroup = "INSA";
in
{
  sops.secrets."travail_vpn/vpn-username" = { };
  sops.secrets."travail_vpn/vpn-password" = {
    mode = "0400";
  };

  environment.systemPackages = [
    (pkgs.writeShellScriptBin "travail-vpn" ''
      ${pkgs.openconnect}/bin/openconnect --protocol=anyconnect \
        --authgroup=${authGroup} \
        --user="$(cat ${config.sops.secrets."travail_vpn/vpn-username".path})" \
        --passwd-on-stdin https://sslvpn.cisr.fr < ${config.sops.secrets."travail_vpn/vpn-password".path}
    '')

    (pkgs.writeShellScriptBin "travail-vpn-stop" ''
      exec ${pkgs.procps}/bin/pkill -INT -x openconnect
    '')
  ];

  security.sudo.extraRules = [
    {
      users = [ local.username ];
      commands = [
        {
          command = "/run/current-system/sw/bin/travail-vpn";
          options = [ "NOPASSWD" ];
        }
        {
          command = "/run/current-system/sw/bin/travail-vpn-stop";
          options = [ "NOPASSWD" ];
        }
      ];
    }
  ];
}
