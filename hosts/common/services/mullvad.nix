{
  config,
  lib,
  local,
  pkgs,
  ...
}:
let
  storeDir = "/srv/.torrents-store"; # stockage réel
  dlDir = "/srv/torrents"; # point de montage noexec

  mullvad = config.services.mullvad-vpn.package;

  settings = [
    "auto-connect set on"
    "lockdown-mode set off"
    "lan set allow"
    "tunnel set quantum-resistant on"
    "tunnel set ipv6 off"
    "dns set default --block-ads --block-trackers --block-malware"
  ];
in
{
  services.mullvad-vpn = {
    enable = true;
    gui = {
      enable = true;
      package = pkgs.mullvad-vpn;
    };
  };

  sops.secrets."mullvad/account-number".mode = "0400";

  systemd.services.mullvad-setup = {
    description = "Connexion et réglages déclaratifs de Mullvad";
    wantedBy = [ "multi-user.target" ];
    after = [
      "mullvad-daemon.service"
      "network-online.target"
    ];
    wants = [ "network-online.target" ];
    requires = [ "mullvad-daemon.service" ];
    path = [
      mullvad
      pkgs.coreutils
      pkgs.gnugrep
    ];
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
    };
    script = ''
      for _ in $(seq 1 30); do
        mullvad status >/dev/null 2>&1 && break
        sleep 1
      done

      if mullvad account get 2>&1 | grep -qi "not logged in"; then
        mullvad account login "$(cat ${config.sops.secrets."mullvad/account-number".path})" \
          || echo "échec de la connexion au compte" >&2
      fi

      ${lib.concatMapStringsSep "\n" (s: "mullvad ${s} || echo 'échec : ${s}' >&2") settings}
    '';
  };

  services.clamav = {
    updater.enable = true;
  };
  services.resolved.enable = true;
  networking.firewall.checkReversePath = "loose";

  # Dossiers créés à l'activation (avant systemd), pour que le montage les trouve.
  system.activationScripts.torrentsDirs = {
    deps = [ "users" ];
    text = ''
      ${pkgs.coreutils}/bin/install -d -m 0700 -o ${local.username} -g users ${storeDir} ${dlDir}
    '';
  };

  fileSystems.${dlDir} = {
    device = storeDir;
    fsType = "none";
    options = [
      "bind"
      "noexec"
      "nosuid"
      "nodev"
      "nofail"
    ];
  };

  environment.systemPackages = [ pkgs.bubblewrap ];
}
