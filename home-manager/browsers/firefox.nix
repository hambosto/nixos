{ config, pkgs, ... }: {
  programs.firefox = {
    enable = true;
    configPath = "${config.xdg.configHome}/mozilla/firefox";
    policies = {
      AIControls = {
        Default = {
          Locked = false;
          Value = "blocked";
        };
      };
      AppAutoUpdate = false;
      AutofillAddressEnabled = false;
      AutofillCreditCardEnabled = false;
      CaptivePortal = false;
      DisableAccounts = true;
      DisableFeedbackCommands = true;
      DisableFirefoxAccounts = true;
      DisableFirefoxStudies = true;
      DisablePocket = true;
      DisableProfileImport = true;
      DisableSetDesktopBackground = true;
      DisableTelemetry = true;
      DontCheckDefaultBrowser = true;
      FirefoxHome = {
        Highlights = false;
        Locked = true;
        Pocket = false;
        Search = true;
        Snippets = false;
        SponsoredPocket = false;
        SponsoredStories = false;
        SponsoredTopSites = false;
        Stories = false;
        TopSites = true;
      };
      FirefoxSuggest = {
        ImproveSuggest = false;
        Locked = true;
        SponsoredSuggestions = false;
        WebSuggestions = false;
      };
      GenerativeAI = {
        Chatbot = false;
        Enabled = false;
        LinkPreviews = false;
        Locked = true;
        TabGroups = false;
      };
      NoDefaultBookmarks = true;
      OfferToSaveLogins = false;
      PasswordManagerEnabled = false;
      Preferences = {
        "extensions.autoDisableScopes" = 0;
        "extensions.update.enabled" = false;
      };
      UserMessaging = {
        ExtensionRecommendations = false;
        FeatureRecommendations = false;
        FirefoxLabs = false;
        Locked = true;
        MoreFromMozilla = false;
        SkipOnboarding = true;
        UrlbarInterventions = false;
      };
    };
    profiles.default = {
      extensions = {
        force = true;
        packages = with pkgs.nur.repos.rycee.firefox-addons; [
          bitwarden
          ublock-origin
          sponsorblock
          material-icons-for-github
        ];
      };
      settings = {
        "app.normandy.api_url" = "";
        "app.normandy.enabled" = false;

        "app.shield.optoutstudies.enabled" = false;

        "apz.overscroll.enabled" = true;

        "breakpad.reportURL" = "";
        "browser.aboutConfig.showWarning" = false;
        "browser.aboutwelcome.enabled" = false;

        "browser.ai.control.default" = "blocked";

        "browser.bookmarks.openInTabClosesMenu" = false;

        "browser.cache.disk.enable" = false;
        "browser.compactmode.show" = true;

        "browser.contentblocking.category" = "strict";
        "browser.crashReports.unsubmittedCheck.enabled" = false;
        "browser.discovery.enabled" = false;

        "browser.download.manager.addToRecentDocs" = false;

        "browser.download.open_pdf_attachments_inline" = true;
        "browser.download.start_downloads_in_tmp_dir" = true;
        "browser.formfill.enable" = false;
        "browser.ml.chat.enabled" = false;
        "browser.ml.chat.menu" = false;
        "browser.ml.enable" = false;
        "browser.ml.linkPreview.enabled" = false;
        "browser.newtabpage.activity-stream.asrouter.userprefs.cfr.addons" = false;
        "browser.newtabpage.activity-stream.asrouter.userprefs.cfr.features" = false;

        "browser.newtabpage.activity-stream.default.sites" = "";
        "browser.newtabpage.activity-stream.feeds.section.topstories" = false;
        "browser.newtabpage.activity-stream.feeds.telemetry" = false;
        "browser.newtabpage.activity-stream.showSponsored" = false;
        "browser.newtabpage.activity-stream.showSponsoredCheckboxes" = false;
        "browser.newtabpage.activity-stream.showSponsoredTopSites" = false;
        "browser.newtabpage.activity-stream.telemetry" = false;
        "browser.places.speculativeConnect.enabled" = false;
        "browser.preferences.moreFromMozilla" = false;
        "browser.privatebrowsing.forceMediaMemoryCache" = true;
        "browser.privateWindowSeparation.enabled" = false;
        "browser.profiles.enabled" = true;

        "browser.safebrowsing.downloads.remote.enabled" = false;
        "browser.search.separatePrivateDefault.ui.enabled" = true;
        "browser.search.suggest.enabled" = false;
        "browser.search.update" = false;
        "browser.sessionstore.interval" = 60000;
        "browser.shell.checkDefaultBrowser" = false;
        "browser.startup.homepage_override.mstone" = "ignore";
        "browser.tabs.crashReporting.sendReport" = false;
        "browser.tabs.groups.smart.enabled" = false;
        "browser.uitour.enabled" = false;
        "browser.urlbar.groupLabels.enabled" = false;
        "browser.urlbar.quicksuggest.enabled" = false;
        "browser.urlbar.speculativeConnect.enabled" = false;

        "browser.urlbar.trending.featureGate" = false;

        "browser.urlbar.trimHttps" = true;
        "browser.urlbar.untrimOnUserInteraction.featureGate" = true;
        "browser.xul.error_pages.expert_bad_cert" = true;
        "content.notify.interval" = 100000;
        "datareporting.healthreport.uploadEnabled" = false;

        "datareporting.policy.dataSubmissionEnabled" = false;
        "datareporting.usage.uploadEnabled" = false;

        "dom.security.https_only_mode" = true;
        "dom.security.https_only_mode_error_page_user_suggestions" = true;
        "editor.truncate_user_pastes" = false;

        "extensions.enabledScopes" = 5;
        "extensions.getAddons.cache.enabled" = false;

        "extensions.getAddons.showPane" = false;
        "extensions.htmlaboutaddons.recommendations.enabled" = false;
        "findbar.highlightAll" = true;

        "full-screen-api.transition-duration.enter" = "0 0";
        "full-screen-api.transition-duration.leave" = "0 0";
        "full-screen-api.warning.timeout" = 0;
        "general.smoothScroll" = true;
        "general.smoothScroll.msdPhysics.enabled" = false;
        "geo.provider.network.url" = "https://beacondb.net/v1/geolocate";

        "gfx.canvas.accelerated.cache-size" = 512;
        "gfx.content.skia-font-cache-size" = 20;

        "image.mem.decode_bytes_at_a_time" = 32768;

        "media.cache_readahead_limit" = 3600;
        "media.cache_resume_threshold" = 1800;

        "media.eme.enabled" = true;
        "media.memory_cache_max_size" = 65536;
        "mousewheel.default.delta_multiplier_y" = 275;
        "network.auth.subresource-http-auth-allow" = 1;
        "network.buffer.cache.count" = 48;
        "network.IDN_show_punycode" = true;

        "network.buffer.cache.size" = 65535;
        "network.dns.disablePrefetch" = true;
        "network.dns.disablePrefetchFromHTTPS" = true;
        "network.dnsCacheExpiration" = 3600;
        "network.http.max-connections" = 1800;
        "network.http.max-persistent-connections-per-server" = 10;
        "network.http.max-urgent-start-excessive-connections-per-host" = 5;

        "network.http.referer.XOriginTrimmingPolicy" = 2;
        "network.http.request.max-start-delay" = 5;

        "network.http.speculative-parallel-limit" = 0;
        "network.prefetch-next" = false;
        "nimbus.rollouts.enabled" = false;

        "pdfjs.enableScripting" = false;

        "permissions.default.desktop-notification" = 2;
        "permissions.default.geo" = 2;
        "permissions.manager.defaultsUrl" = "";
        "privacy.antitracking.isolateContentScriptResources" = true;
        "privacy.globalprivacycontrol.enabled" = true;

        "privacy.history.custom" = true;

        "security.csp.reporting.enabled" = false;
        "security.OCSP.enabled" = 0;

        "security.ssl.treat_unsafe_negotiation_as_broken" = true;
        "security.tls.enable_0rtt_data" = false;

        "signon.formlessCapture.enabled" = false;
        "signon.privateBrowsingCapture.enabled" = false;

        "signon.rememberSignons" = false;
        "toolkit.coverage.endpoint.base" = "";
        "toolkit.coverage.opt-out" = true;

        "toolkit.legacyUserProfileCustomizations.stylesheets" = true;
        "toolkit.telemetry.archive.enabled" = false;
        "toolkit.telemetry.bhrPing.enabled" = false;
        "toolkit.telemetry.coverage.opt-out" = true;
        "toolkit.telemetry.enabled" = false;
        "toolkit.telemetry.firstShutdownPing.enabled" = false;
        "toolkit.telemetry.newProfilePing.enabled" = false;
        "toolkit.telemetry.server" = "data:,";
        "toolkit.telemetry.shutdownPingSender.enabled" = false;
        "toolkit.telemetry.unified" = false;
        "toolkit.telemetry.updatePing.enabled" = false;
      };
    };
  };
}
