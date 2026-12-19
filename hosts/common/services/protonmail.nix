{ pkgs, ... }:
{
  services.protonmail-bridge.enable = true;

  systemd.user.services.protonmail-bridge = {
    unitConfig = {
      StartLimitIntervalSec = 600;
      StartLimitBurst = 2;
    };
    serviceConfig = {
      ExecStartPre = "${pkgs.bash}/bin/bash -c 'until ${pkgs.systemd}/bin/busctl --user get-property org.freedesktop.secrets /org/freedesktop/secrets/aliases/default org.freedesktop.Secret.Collection Locked 2>/dev/null | grep -q false; do sleep 2; done'";
      TimeoutStartSec = "infinity";
      RestartSec = "10s";
    };
  };
}
