{ pkgs, lib, ... }:
let
  tuigreetArgs = [
    "--time"
    "--time-format '%A %d %B %Y, %H:%M'"
    "--greeting 'Bienvenue'"
    "--greet-align center"
    "--remember"
    "--remember-user-session"
    "--asterisks"
    "--asterisks-char '•'"
    "--width 60"
    "--window-padding 2"
    "--container-padding 2"
    "--prompt-padding 1"
    "--theme 'border=magenta;text=white;prompt=green;time=cyan;action=blue;button=yellow;container=black;input=white;title=magenta;greet=magenta'"
    "--power-shutdown 'systemctl poweroff'"
    "--power-reboot 'systemctl reboot'"
    "--cmd /run/current-system/sw/bin/niri-session"
  ];
in
{
  services.greetd = {
    enable = true;
    settings.default_session = {
      command = "${pkgs.tuigreet}/bin/tuigreet ${lib.concatStringsSep " " tuigreetArgs}";
      user = "greeter";
    };
  };

  systemd.services.greetd.serviceConfig = {
    Type = "idle";
    StandardInput = "tty";
    StandardOutput = "tty";
    StandardError = "journal";
    TTYReset = true;
    TTYVHangup = true;
    TTYVTDisallocate = true;
  };
}
