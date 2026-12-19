{ local, ... }:
{
  services.tlp.enable = true;
  services.power-profiles-daemon.enable = false;
  services.asusd.enable = true;
  services.supergfxd.enable = false;

  security.sudo.extraRules = [
    {
      users = [ local.username ];
      commands = [
        {
          command = "/run/current-system/sw/bin/tlp performance";
          options = [ "NOPASSWD" ];
        }
        {
          command = "/run/current-system/sw/bin/tlp balanced";
          options = [ "NOPASSWD" ];
        }
        {
          command = "/run/current-system/sw/bin/tlp power-saver";
          options = [ "NOPASSWD" ];
        }
      ];
    }
  ];

}
