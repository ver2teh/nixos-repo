{ pkgs, ... }:
{
  services.tlp = {
    enable = true;
    settings = {
      CPU_SCALING_GOVERNOR_ON_AC = "performance";
      CPU_SCALING_GOVERNOR_ON_BAT = "powersave";
      CPU_ENERGY_PERF_POLICY_ON_BAT = "power";
      START_CHARGE_THRESH_BAT0 = 40;
      STOP_CHARGE_THRESH_BAT0 = 80;
    };
  };

  security.sudo.extraRules = [
    {
      users = [ "afoucaultc" ];
      commands = [
        {
          command = "/run/current-system/sw/bin/tlp performance";
          options = [ "NOPASSWD" ];
        }
        {
          command = "/run/current-system/sw/bin/tlp power-saver";
          options = [ "NOPASSWD" ];
        }
        {
          command = "/run/current-system/sw/bin/tlp balanced";
          options = [ "NOPASSWD" ];
        }
      ];
    }
  ];

  services.power-profiles-daemon.enable = false;
  powerManagement.enable = true;
  # gestion thermique
  services.thermald.enable = true;
  # lecture capteurs
  environment.systemPackages = [ pkgs.lm_sensors ];
  boot.kernelModules = [ "coretemp" ];
}
