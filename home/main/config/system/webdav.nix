{ local, config, ... }:
{
  sops.secrets.zaclys_pass = { };

  systemd.user.services.rclone-config.Unit = {
    After = [ "sops-nix.service" ];
    Wants = [ "sops-nix.service" ];
  };

  programs.rclone = {
    enable = true;
    remotes.zaclys = {
      config = {
        type = "webdav";
        url = "https://cncloud.zaclys.com/remote.php/dav/files/${local.emails.zaclys.username}";
        vendor = "nextcloud";
        user = local.emails.zaclys.username;
      };
      secrets.pass = config.sops.secrets.zaclys_pass.path;
      mounts."" = {
        enable = true;
        mountPoint = "${config.home.homeDirectory}/Zaclys";
        options = {
          vfs-cache-mode = "full";
          dir-cache-time = "5m";
        };
      };
    };
  };
}
