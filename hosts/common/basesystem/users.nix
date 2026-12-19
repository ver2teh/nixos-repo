{ pkgs, local, ... }:
{
  users.users.${local.username} = {
    isNormalUser = true;
    description = local.username;
    extraGroups = [
      "networkmanager"
      "wheel"
      "adbusers"
    ];
    shell = pkgs.zsh;
  };
  programs.zsh.enable = true;
}
