# montage du disque 2 par nautilus
{ ... }:
{
  services.udisks2.enable = true;
  security.polkit.enable = true;
  services.udev.extraRules = ''
    ENV{ID_FS_UUID}=="92cc2f45-eed2-491e-b973-611d170cf652", ENV{UDISKS_SYSTEM}="0"
  '';
}
