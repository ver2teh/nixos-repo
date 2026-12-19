{ local, ... }:
{
  #INFO: passé à keepass
  # gnome keyring
  # services.gnome-keyring = {
  #   enable = true;
  #   components = [ "secrets" ];
  # };

  # gpg keys
  programs.gpg.enable = true;
  services.gpg-agent = {
    enable = true;
  };
  # sops secrets management
  sops.age.keyFile = "/home/${local.username}/.config/sops/age/keys.txt";
  sops.defaultSopsFile = ../../../../secrets/secrets.yaml; # WARNING: bien vérifier l'emplacement du fichier
  sops.defaultSopsFormat = "yaml";

  #TODO: configurer accès SSH à distance

  # ssh management
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    settings = {
      "gitlab.com" = {
        identityFile = "~/.ssh/id_gitlab";
        identitiesOnly = true;
      };
      "gitea.zaclys.com" = {
        identityFile = "~/.ssh/id_gitea";
        identitiesOnly = true;
      };
      "github.com" = {
        identityFile = "~/.ssh/id_github";
        identitiesOnly = true;
      };
    };
  };
}
