# Policies (policies.json) : réglages imposés, non modifiables depuis l'interface.
# Liste complète : https://mozilla.github.io/policy-templates/
{
  programs.zen-browser.policies = {
    DisableAppUpdate = true; # mis à jour via nixpkgs
    # rapports à firefox
    DisableFeedbackCommands = true;
    DisableFirefoxStudies = true;
    DisablePocket = true;
    DisableTelemetry = true;
    DontCheckDefaultBrowser = true;

    NoDefaultBookmarks = true;
    # refuse les popup inutiles
    UserMessaging = {
      ExtensionRecommendations = false;
      FeatureRecommendations = false;
      MoreFromMozilla = false;
      SkipOnboarding = true;
      UrlbarInterventions = false;
    };

    # autofill mot de passe via keepass
    OfferToSaveLogins = false;
    PasswordManagerEnabled = false;
    AutofillAddressEnabled = false;
    AutofillCreditCardEnabled = false;

    # sécurité
    # une page en http:// demande une confirmation explicite
    HttpsOnlyMode = "force_enabled";
    # pas de préchargement DNS
    NetworkPrediction = false;
    # empêchement strict du tracking
    EnableTrackingProtection = {
      Value = true;
      Locked = true;
      Category = "strict";
      Cryptomining = true;
      Fingerprinting = true;
      EmailTracking = true;
    };
    # empêche la demande de localisation par les sites
    Permissions = {
      Notifications = {
        BlockNewRequests = true;
        Locked = false;
      };
      Location = {
        BlockNewRequests = true;
        Locked = false;
      };
    };
  };
}
