{ config, pkgs, ... }:
let
  theme = import ../theme.nix { inherit config pkgs; };
  inherit (theme) icons;

  tlpStatus = pkgs.writeShellScript "waybar-tlp-status" ''
    #!/usr/bin/env bash
    state_file="$HOME/.cache/waybar-tlp-profile"
    current="$(cat "$state_file" 2>/dev/null)"
    [ -z "$current" ] && current="balanced"
    case "$current" in
      performance)
        printf '{"text":"${icons.tlpPerformance}","tooltip":"Profil TLP : Performance (secteur forcé)\\nClic gauche : profil suivant (Équilibré)\\nClic droit : revenir à Équilibré","class":"performance"}\n'
        ;;
      power-saver)
        printf '{"text":"${icons.tlpPowerSaver}","tooltip":"Profil TLP : Économie (batterie forcée)\\nClic gauche : profil suivant (Performance)\\nClic droit : revenir à Équilibré","class":"power-saver"}\n'
        ;;
      *)
        printf '{"text":"${icons.tlpBalanced}","tooltip":"Profil TLP : Équilibré (automatique secteur/batterie)\\nClic gauche : profil suivant (Économie)","class":"balanced"}\n'
        ;;
    esac
  '';
  tlpToggle = pkgs.writeShellScript "waybar-tlp-toggle" ''
    state_file="$HOME/.cache/waybar-tlp-profile"
    mkdir -p "$(dirname "$state_file")"
    current="$(cat "$state_file" 2>/dev/null)"
    [ -z "$current" ] && current="balanced"
    case "$current" in
      performance) next="balanced" ;;
      balanced)    next="power-saver" ;;
      power-saver) next="performance" ;;
      *)           next="balanced" ;;
    esac
    case "$next" in
      performance) sudo /run/current-system/sw/bin/tlp performance ;;
      power-saver) sudo /run/current-system/sw/bin/tlp power-saver ;;
      balanced)    sudo /run/current-system/sw/bin/tlp balanced ;;
    esac
    notify-send -a waybar -u low -t 1500 "TLP" "Profil : $next" || true
    echo "$next" > "$state_file"
  '';

  tlpReset = pkgs.writeShellScript "waybar-tlp-reset" ''
    state_file="$HOME/.cache/waybar-tlp-profile"
    mkdir -p "$(dirname "$state_file")"
    sudo /run/current-system/sw/bin/tlp start
    echo "balanced" > "$state_file"
    notify-send -a waybar -u low -t 1500 "TLP" "Profil Équilibré (automatique)" || true
  '';
in
{
  programs.waybar = {
    settings.mainBar = {
      "custom/tlp" = {
        exec = "${tlpStatus}";
        return-type = "json";
        interval = 10;
        on-click = "${tlpToggle}";
        on-click-right = "${tlpReset}";
        format = "{}";
      };
    };
  };
}
