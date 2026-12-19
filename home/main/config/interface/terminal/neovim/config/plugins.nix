# Importe automatiquement tous les fichiers ../plugins/*.nix
{ lib, ... }:
{
  imports = lib.pipe (builtins.readDir ../plugins) [
    (lib.filterAttrs (name: type: type == "regular" && lib.hasSuffix ".nix" name))
    (lib.mapAttrsToList (name: _: ../plugins + "/${name}"))
  ];
}
