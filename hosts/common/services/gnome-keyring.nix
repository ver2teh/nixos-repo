{ lib, ... }:
{
  services.gnome.gnome-keyring.enable = lib.mkForce false;
  security.pam.services.login.enableGnomeKeyring = lib.mkForce false;
  security.pam.services.greetd.enableGnomeKeyring = lib.mkForce false;
}
