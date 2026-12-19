# Préférences about:config, en deux couches :
#   1. policies.Preferences : IMPOSÉES (verrouillées), pour la sécurité
#   2. profiles.default.settings : écrites dans user.js à chaque démarrage (modifiables en cours de session, ré-appliquées au redémarrage). Toujours mettre les clés entre guillemets.
# Les polices et couleurs ne sont PAS ici : elles viennent de stylix.
{
  programs.zen-browser.policies.Preferences =
    let
      mkLockedAttrs = builtins.mapAttrs (
        _: value: {
          Value = value;
          Status = "locked";
        }
      );
    in
    mkLockedAttrs {
      # bloqueur de popups
      "dom.disable_open_during_load" = true;
      # pas de préchargement réseau
      "network.dns.disablePrefetch" = true;
      "network.prefetch-next" = false;
      "network.http.speculative-parallel-limit" = 0;
      # affiche les domaines internationalisés en punycode (anti-homographes / phishing)
      "network.IDN_show_punycode" = true;
    };

  programs.zen-browser.profiles.default = {
    # moteur de recherche
    search = {
      force = true;
      default = "ddg"; # duck duck go
    };

    settings = {
      # --- Sécurité / vie privée ---
      "privacy.globalprivacycontrol.enabled" = true; # signal "Do Not Sell" envoyé aux sites
      "pdfjs.enableScripting" = false; # pas de JavaScript dans les PDF
      "media.peerconnection.ice.default_address_only" = true; # WebRTC : n'expose pas les IP locales
      "browser.discovery.enabled" = false; # pas d'extensions "recommandées"

      # --- Page d'accueil / barre d'adresse ---
      "browser.startup.page" = 1;
      "browser.newtabpage.activity-stream.showSponsored" = false;
      "browser.newtabpage.activity-stream.showSponsoredTopSites" = false;
      "browser.urlbar.suggest.history" = false;
      "browser.urlbar.suggest.openpage" = false;
      "browser.urlbar.suggest.searches" = false;
      "browser.urlbar.suggest.engines" = false;
      "browser.urlbar.showSearchSuggestionsFirst" = false;

      # --- Confort ---
      "intl.accept_languages" = "fr,en,es";
      "general.autoScroll" = true;
      "browser.download.useDownloadDir" = false; # demande où enregistrer
      "browser.toolbars.bookmarks.visibility" = "always";
      "media.videocontrols.picture-in-picture.video-toggle.enabled" = false;

      # --- Zen ---
      "zen.welcome-screen.seen" = true;
      "zen.view.compact.enable-at-startup" = true;

      # --- Firefox Sync ---
      "services.sync.engine.bookmarks" = false;
      "services.sync.engine.addons" = false;
      "services.sync.engine.prefs" = false;
    };
  };
}
