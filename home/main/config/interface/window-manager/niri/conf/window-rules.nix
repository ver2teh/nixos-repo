# niri msg windows pour trouver les app id
{ ... }:
{
  programs.niri.settings.window-rules = [
    {
      matches = [ { app-id = "^zen-beta$"; } ];
      open-fullscreen = true;
    }
    {
      matches = [ { title = "^Picture-in-Picture$"; } ];
      open-floating = true;
      default-floating-position = {
        x = 16;
        y = 16;
        relative-to = "bottom-right";
      };
    }
    {
      matches = [
        { app-id = "^(pavucontrol|blueman-manager)$"; }
        { app-id = "^kitty-fetch$"; }
        { title = "^nmtui"; }
        { app-id = "^nm-connection-editor"; }
        { app-id = "^org.pulseaudio.pavucontrol"; }
        { app-id = "^org.keepassxc.KeePassXC"; }
      ];
      open-floating = true;
    }

    {
      matches = [
        #{ app-id = "^Zotero$"; }
        { app-id = "^thunderbird$"; }
        #{ app-id = "^zen-beta$"; }
        #{ app-id = "^firefox$"; }
        { app-id = "^org.gnome.Nautilus$"; }
        #{ app-id = "^vesktop$"; }
      ];
      opacity = 0.9;
      clip-to-geometry = true;
    }
    {
      matches = [
        { app-id = "^mpv$"; }
        { app-id = "^inkscape$"; }
        { app-id = "^libreoffice.$"; }
      ];
      open-fullscreen = true;
    }
    {
      matches = [ { app-id = "^org.pwmt.zathura$"; } ];
      default-column-width = {
        proportion = 0.33;
      };
    }
    {
      matches = [ { app-id = "^gimp$"; } ];
      opacity = 1.0;
    }
  ];
}
