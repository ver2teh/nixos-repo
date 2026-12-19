# Extensions : installées via les policies (ExtensionSettings), sans input supplémentaire.
#
# Pattern : "ID-de-l-extension" = "slug-AMO";
#   - ID   : about:debugging#/runtime/this-firefox (champ "ID de l'extension"),
#            ou page AMO → "Copy add-on ID"
#   - slug : fin de l'URL https://addons.mozilla.org/firefox/addon/<slug>/
{
  programs.zen-browser.policies =
    let
      mkExtensionSettings = builtins.mapAttrs (
        _: slug: {
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/${slug}/latest.xpi";
          installation_mode = "force_installed";
        }
      );
    in
    {
      ExtensionSettings = mkExtensionSettings {
        "uBlock0@raymondhill.net" = "ublock-origin";
        "{446900e4-71c2-419f-a6a7-df9c091e268b}" = "bitwarden-password-manager";
        "{d7742d87-e61d-4b78-b8a1-b469842139fa}" = "vimium-ff";
        "zotero@chnm.gmu.edu" = "zotero-connector";
        "authenticator@mymindstorm" = "auth-helper";
        # extension JabRef (le slug AMO est "jabref", l'ID est "@jabfox")
        # "@jabfox" = "jabref";
      };

      #  option pour que seules les extensions déclarées soient installables
      "*" = {
        installation_mode = "blocked";
        blocked_install_message = "Extension non déclarée dans la config Nix.";
      };
    };

  # Boutons d'extensions visibles dans la barre de navigation (ordre = ordre d'affichage).
  # Les extensions non listées restent accessibles via le menu des extensions.
  programs.zen-browser.profiles.default.extensionButtons = {
    "nav-bar" = [
      "zotero@chnm.gmu.edu"
      "{d7742d87-e61d-4b78-b8a1-b469842139fa}"
      "uBlock0@raymondhill.net"
      "{446900e4-71c2-419f-a6a7-df9c091e268b}"
      "authenticator@mymindstorm"
    ];
  };
}
