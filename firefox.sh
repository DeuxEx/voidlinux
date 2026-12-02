sudo xbps-install firefox

generate_mod_values(){
    PREFS_FILE=$(find ~/.config/mozilla/firefox ~/.mozilla/firefox -name "prefs.js" 2>/dev/null | head -n 1)
    
    if [ -z "$PREFS_FILE" ]; then
        echo "Error: Could not find prefs.js"
    else
        cat << 'EOF' > restore_firefox_prefs.sh
    #!/bin/bash
    
    # Locate the active profile directory (supports both XDG and legacy paths)
    PROFILE_DIR=$(find ~/.config/mozilla/firefox ~/.mozilla/firefox -maxdepth 2 -name "prefs.js" -printf "%h\n" 2>/dev/null | head -n 1)
    
    if [ -z "$PROFILE_DIR" ]; then
        echo "Firefox profile directory not found. Launch Firefox once first to generate a profile."
        exit 1
    fi
    
    cat << 'INNER_EOF' > "$PROFILE_DIR/user.js"
    EOF
    
        grep '^user_pref(' "$PREFS_FILE" >> restore_firefox_prefs.sh
    
        cat << 'EOF' >> restore_firefox_prefs.sh
    INNER_EOF
    
    echo "Applied custom preferences to $PROFILE_DIR/user.js"
    EOF
    
        chmod +x restore_firefox_prefs.sh
        echo "Exported $(grep -c '^user_pref(' "$PREFS_FILE") settings from $PREFS_FILE into ./restore_firefox_prefs.sh"
    fi
}



deploy_settings(){
    cat restore_firefox_prefs.sh
    #!/bin/bash
    
    # Locate the active profile directory (supports both XDG and legacy paths)
    PROFILE_DIR=$(find ~/.config/mozilla/firefox ~/.mozilla/firefox -maxdepth 2 -name "prefs.js" -printf "%h\n" 2>/dev/null | head -n 1)
    
    if [ -z "$PROFILE_DIR" ]; then
        echo "Firefox profile directory not found. Launch Firefox once first to generate a profile."
        exit 1
    fi
    
    cat << 'INNER_EOF' > "$PROFILE_DIR/user.js"
    user_pref("app.normandy.first_run", false);
    user_pref("app.normandy.migrationsApplied", 12);
    user_pref("app.normandy.user_id", "7eda5288-a4ca-4094-b27d-922421455723");
    user_pref("app.update.lastUpdateTime.addon-background-update-timer", 1796021339);
    user_pref("app.update.lastUpdateTime.browser-cleanup-thumbnails", 1796036082);
    user_pref("app.update.lastUpdateTime.glean-addons-daily", 1796021339);
    user_pref("app.update.lastUpdateTime.recipe-client-addon-run", 1796021339);
    user_pref("app.update.lastUpdateTime.region-update-timer", 1795789025);
    user_pref("app.update.lastUpdateTime.rs-experiment-loader-timer", 1796036055);
    user_pref("app.update.lastUpdateTime.services-settings-poll-changes", 1796021339);
    user_pref("app.update.lastUpdateTime.suggest-ingest", 1796021339);
    user_pref("app.update.lastUpdateTime.xpi-signature-verification", 1796021339);
    user_pref("browser.aboutwelcome.didSeeFinalScreen", true);
    user_pref("browser.bookmarks.addedImportButton", true);
    user_pref("browser.bookmarks.restore_default_bookmarks", false);
    user_pref("browser.contentblocking.category", "custom");
    user_pref("browser.contextual-services.contextId", "ed0ff88f-3e8d-4584-a552-b59505355481");
    user_pref("browser.contextual-services.contextId.timestamp-in-seconds", 1795788996);
    user_pref("browser.download.panel.shown", true);
    user_pref("browser.download.viewableInternally.typeWasRegistered.avif", true);
    user_pref("browser.download.viewableInternally.typeWasRegistered.jxl", true);
    user_pref("browser.download.viewableInternally.typeWasRegistered.webp", true);
    user_pref("browser.engagement.sidebar-button.has-used", true);
    user_pref("browser.ipProtection.hasSeenFeature", true);
    user_pref("browser.laterrun.bookkeeping.profileCreationTime", 1780086612);
    user_pref("browser.laterrun.bookkeeping.sessionCount", 1);
    user_pref("browser.migration.version", 184);
    user_pref("browser.ml.chat.nimbus", "copilot-chatbot-sunset:control");
    user_pref("browser.newtabpage.activity-stream.impressionId", "{e7a38450-c885-42fb-98ad-5497b95e4e58}");
    user_pref("browser.newtabpage.activity-stream.newtabWallpapers.user.enabled.migrated", true);
    user_pref("browser.newtabpage.activity-stream.system.showWeatherOptIn", false);
    user_pref("browser.newtabpage.activity-stream.widgets.weather.enabled", false);
    user_pref("browser.newtabpage.storageVersion", 1);
    user_pref("browser.pageActions.persistedActions", "{\"ids\":[\"bookmark\"],\"idsInUrlbar\":[\"bookmark\"],\"idsInUrlbarPreProton\":[],\"version\":1}");
    user_pref("browser.pagethumbnails.storage_version", 3);
    user_pref("browser.proton.toolbar.version", 3);
    user_pref("browser.region.update.updated", 1795789026);
    user_pref("browser.rights.3.shown", true);
    user_pref("browser.safebrowsing.provider.mozilla.lastupdatetime", "1796021312275");
    user_pref("browser.safebrowsing.provider.mozilla.nextupdatetime", "1796042912275");
    user_pref("browser.search.region", "SE");
    user_pref("browser.search.serpEventTelemetryCategorization.regionEnabled", false);
    user_pref("browser.search.totalSearches", 3);
    user_pref("browser.sessionstore.upgradeBackup.latestBuildID", "20261125025455");
    user_pref("browser.shell.mostRecentDateSetAsDefault", "1796036053");
    user_pref("browser.startup.couldRestoreSession.count", 2);
    user_pref("browser.startup.homepage_override.buildID", "20261125025455");
    user_pref("browser.startup.homepage_override.mstone", "161.0");
    user_pref("browser.startup.lastColdStartupCheck", 1796036054);
    user_pref("browser.termsofuse.prefMigrationCheck", true);
    user_pref("browser.toolbarbuttons.introduced.sidebar-button", true);
    user_pref("browser.topsites.contile.cacheValidFor", 10800);
    user_pref("browser.topsites.contile.lastFetch", 1796036354);
    user_pref("browser.translations.automaticallyPopup", false);
    user_pref("browser.translations.mostRecentTargetLanguages", "en");
    user_pref("browser.uiCustomization.state", "{\"placements\":{\"widget-overflow-fixed-list\":[],\"unified-extensions-area\":[],\"nav-bar\":[\"back-button\",\"forward-button\",\"stop-reload-button\",\"customizableui-special-spring1\",\"vertical-spacer\",\"urlbar-container\",\"customizableui-special-spring2\",\"downloads-button\",\"fxa-toolbar-menu-button\",\"reset-pbm-toolbar-button\",\"unified-extensions-button\"],\"toolbar-menubar\":[\"menubar-items\"],\"TabsToolbar\":[\"tabbrowser-tabs\",\"new-tab-button\",\"customizableui-special-spring3\",\"alltabs-button\",\"smartwindow-group-tabs-button\",\"ai-window-toggle\"],\"vertical-tabs\":[],\"PersonalToolbar\":[\"import-button\",\"personal-bookmarks\"]},\"seen\":[\"reset-pbm-toolbar-button\",\"developer-button\",\"screenshot-button\",\"ai-window-toggle\",\"smartwindow-group-tabs-button\"],\"dirtyAreaCache\":[\"nav-bar\",\"vertical-tabs\",\"PersonalToolbar\",\"toolbar-menubar\",\"TabsToolbar\"],\"currentVersion\":28,\"newElementCount\":3}");
    user_pref("browser.urlbar.lastUrlbarSearchSeconds", 1793969407);
    user_pref("browser.urlbar.placeholderName", "Google");
    user_pref("browser.urlbar.placeholderName.private", "Google");
    user_pref("browser.urlbar.quickactions.timesShownOnboardingLabel", 3);
    user_pref("browser.urlbar.quicksuggest.migrationVersion", 7);
    user_pref("browser.urlbar.tipShownCount.searchTip_onboard", 4);
    user_pref("browser.urlbar.tipShownCount.searchTip_redirect", 4);
    user_pref("captchadetection.lastSubmission", 1780086);
    user_pref("datareporting.dau.cachedUsageProfileGroupID", "fa8df576-b6b5-4bea-b3cb-f944a962dbcb");
    user_pref("datareporting.dau.cachedUsageProfileID", "9baaab8c-e2cf-48be-ae01-32127ccf6ed8");
    user_pref("datareporting.policy.dataSubmissionPolicyAcceptedVersion", 2);
    user_pref("datareporting.policy.dataSubmissionPolicyNotifiedTime", "1780086613894");
    user_pref("devtools.everOpened", true);
    user_pref("devtools.toolbox.selectedTool", "accessibility");
    user_pref("devtools.toolsidebar-height.inspector", 350);
    user_pref("devtools.toolsidebar-width.inspector", 700);
    user_pref("devtools.toolsidebar-width.inspector.splitsidebar", 350);
    user_pref("distribution.iniFile.exists.appversion", "161.0");
    user_pref("distribution.iniFile.exists.value", false);
    user_pref("doh-rollout.doneFirstRun", true);
    user_pref("doh-rollout.home-region", "SE");
    user_pref("dom.forms.autocomplete.formautofill", true);
    user_pref("dom.push.userAgentID", "8a6d40485ca24ce199de40dc1d53bf6b");
    user_pref("extensions.activeThemeID", "default-theme@mozilla.org");
    user_pref("extensions.blocklist.pingCountVersion", -1);
    user_pref("extensions.colorway-builtin-themes-cleanup", 1);
    user_pref("extensions.databaseSchema", 37);
    user_pref("extensions.getAddons.cache.lastUpdate", 1796021339);
    user_pref("extensions.getAddons.databaseSchema", 6);
    user_pref("extensions.lastAppBuildId", "20261125025455");
    user_pref("extensions.lastAppVersion", "161.0");
    user_pref("extensions.lastPlatformVersion", "161.0");
    user_pref("extensions.pendingOperations", false);
    user_pref("extensions.pictureinpicture.enable_picture_in_picture_overrides", true);
    user_pref("extensions.quarantinedDomains.list", "autoatendimento.bb.com.br,ibpf.sicredi.com.br,ibpj.sicredi.com.br,internetbanking.caixa.gov.br,www.ib12.bradesco.com.br,www2.bancobrasil.com.br");
    user_pref("extensions.signatureCheckpoint", 1);
    user_pref("extensions.webextensions.uuids", "{\"data-leak-blocker@mozilla.com\":\"7e8d811f-0c93-4d3b-9b27-8124747dd67c\",\"formautofill@mozilla.org\":\"c65dee2b-d632-466b-a7c0-fcb1e8fbe21f\",\"ipp-activator@mozilla.com\":\"30e5032a-5d97-4617-a17e-4298951b8d21\",\"pictureinpicture@mozilla.org\":\"2ec5f97a-c4a3-4fa2-b510-fadef0de2774\",\"addons-search-detection@mozilla.com\":\"365312ea-92a2-414c-8f76-aa1a14a03001\",\"webcompat@mozilla.org\":\"9a310967-e580-48bf-b3e8-4eafebbc122d\",\"newtab@mozilla.org\":\"201f1aeb-adaa-4299-9d4c-e80c977f2f75\",\"default-theme@mozilla.org\":\"368346b6-de50-4932-a2fb-518de0d5c606\"}");
    user_pref("gecko.handlerService.defaultHandlersVersion", 1);
    user_pref("idle.lastDailyNotification", 1796021410);
    user_pref("layout.css.prefers-color-scheme.content-override", 0);
    user_pref("media.gmp-gmpopenh264.abi", "x86_64-gcc3");
    user_pref("media.gmp-gmpopenh264.hashValue", "f5246bf14d038adf4ce0c4360262ab722bc3de4220f047c3d542b4c564074b4877dc8659e3125c5171c749e7ce93f20cc63777eb5e1539e960670cbc5f30ac85");
    user_pref("media.gmp-gmpopenh264.lastDownload", 1780142684);
    user_pref("media.gmp-gmpopenh264.lastInstallStart", 1780142683);
    user_pref("media.gmp-gmpopenh264.lastUpdate", 1780142684);
    user_pref("media.gmp-gmpopenh264.version", "2.6.0");
    user_pref("media.gmp-manager.buildID", "20261125025455");
    user_pref("media.gmp-manager.lastCheck", 1796021371);
    user_pref("media.gmp-manager.lastEmptyCheck", 1796021371);
    user_pref("media.gmp.storage.version.observed", 1);
    user_pref("media.videocontrols.picture-in-picture.video-toggle.first-seen-secs", 1780146068);
    user_pref("media.videocontrols.picture-in-picture.video-toggle.has-used", true);
    user_pref("messaging-system.activeWebPushSubscriptionCount", 1);
    user_pref("network.cookie.CHIPS.lastMigrateDatabase", 2);
    user_pref("network.cookie.validation.lastEpoch", 1);
    user_pref("network.http.referer.disallowCrossSiteRelaxingDefault.top_navigation", true);
    user_pref("nimbus.firstUpdateComplete", true);
    user_pref("nimbus.migrations.after-remote-settings-update", 0);
    user_pref("nimbus.migrations.after-store-initialized", 7);
    user_pref("nimbus.migrations.init-started", 2);
    user_pref("nimbus.profileId", "6e33a8fe-573d-45e2-bda5-2d0ec5916ba4");
    user_pref("pdfjs.enabledCache.state", true);
    user_pref("pdfjs.migrationVersion", 2);
    user_pref("places.database.lastMaintenance", 1795789169);
    user_pref("privacy.annotate_channels.strict_list.enabled", true);
    user_pref("privacy.bounceTrackingProtection.hasMigratedUserActivationData", true);
    user_pref("privacy.bounceTrackingProtection.mode", 1);
    user_pref("privacy.clearOnShutdown_v2.formdata", true);
    user_pref("privacy.fingerprintingProtection", true);
    user_pref("privacy.purge_trackers.date_in_cookie_database", "0");
    user_pref("privacy.purge_trackers.last_purge", "1796021413589");
    user_pref("privacy.query_stripping.enabled", true);
    user_pref("privacy.query_stripping.enabled.pbmode", true);
    user_pref("privacy.sanitize.clearOnShutdown.hasMigratedToNewPrefs3", true);
    user_pref("privacy.sanitize.pending", "[{\"id\":\"newtab-container\",\"itemsToClear\":[],\"options\":{}}]");
    user_pref("privacy.trackingprotection.allow_list.convenience.enabled", false);
    user_pref("privacy.trackingprotection.allow_list.hasMigratedCategoryPrefs", true);
    user_pref("privacy.trackingprotection.allow_list.hasUserInteractedWithETPSettings", true);
    user_pref("privacy.trackingprotection.consentmanager.skip.pbmode.enabled", false);
    user_pref("privacy.trackingprotection.emailtracking.enabled", true);
    user_pref("privacy.trackingprotection.enabled", true);
    user_pref("privacy.trackingprotection.socialtracking.enabled", true);
    user_pref("services.settings.base_attachments_url", "https://firefox.settings.services.mozilla.com/v2|https://firefox-settings-attachments.cdn.mozilla.net/");
    user_pref("services.settings.blocklists.addons-bloomfilters.last_check", 1796027894);
    user_pref("services.settings.blocklists.gfx.last_check", 1796027894);
    user_pref("services.settings.clock_skew_seconds", 769);
    user_pref("services.settings.last_etag", "1796026831170");
    user_pref("services.settings.last_update_seconds", 1796027894);
    user_pref("services.settings.main.addons-data-leak-blocker-domains.last_check", 1796027894);
    user_pref("services.settings.main.addons-manager-settings.last_check", 1796027894);
    user_pref("services.settings.main.ai-window-prompts.last_check", 1796027894);
    user_pref("services.settings.main.anti-tracking-url-decoration.last_check", 1796027894);
    user_pref("services.settings.main.bounce-tracking-protection-exceptions.last_check", 1796027894);
    user_pref("services.settings.main.cfr.last_check", 1796027894);
    user_pref("services.settings.main.cookie-banner-rules-list.last_check", 1796027894);
    user_pref("services.settings.main.devtools-compatibility-browsers.last_check", 1796027894);
    user_pref("services.settings.main.devtools-devices.last_check", 1796027894);
    user_pref("services.settings.main.doh-config.last_check", 1796027894);
    user_pref("services.settings.main.doh-providers.last_check", 1796027894);
    user_pref("services.settings.main.fingerprinting-protection-overrides.last_check", 1796027894);
    user_pref("services.settings.main.fxmonitor-breaches.last_check", 1796027894);
    user_pref("services.settings.main.fxrelay-allowlist.last_check", 1796027894);
    user_pref("services.settings.main.fxrelay-denylist.last_check", 1796027894);
    user_pref("services.settings.main.hijack-blocklists.last_check", 1796027894);
    user_pref("services.settings.main.language-dictionaries.last_check", 1796027894);
    user_pref("services.settings.main.message-groups.last_check", 1796027894);
    user_pref("services.settings.main.moz-essential-domain-fallbacks.last_check", 1796027894);
    user_pref("services.settings.main.ms-action-allowlists.last_check", 1796027894);
    user_pref("services.settings.main.ms-language-packs.last_check", 1796027894);
    user_pref("services.settings.main.newtab-frecency-boosted-sponsors.last_check", 1796027894);
    user_pref("services.settings.main.newtab-section-layouts.last_check", 1796027894);
    user_pref("services.settings.main.newtab-sections-ordering.last_check", 1796027894);
    user_pref("services.settings.main.newtab-sponsored-topsites-scoring.last_check", 1796027894);
    user_pref("services.settings.main.newtab-wallpapers-v2.last_check", 1796027894);
    user_pref("services.settings.main.nimbus-desktop-experiments.last_check", 1796027894);
    user_pref("services.settings.main.nimbus-secure-experiments.last_check", 1796027894);
    user_pref("services.settings.main.normandy-recipes-capabilities.last_check", 1796027894);
    user_pref("services.settings.main.partitioning-exempt-urls.last_check", 1796027894);
    user_pref("services.settings.main.password-recipes.last_check", 1796027894);
    user_pref("services.settings.main.password-rules.last_check", 1796027894);
    user_pref("services.settings.main.query-stripping.last_check", 1796027894);
    user_pref("services.settings.main.remote-permissions.last_check", 1796027894);
    user_pref("services.settings.main.search-categorization.last_check", 1796027894);
    user_pref("services.settings.main.search-config-icons.last_check", 1796027894);
    user_pref("services.settings.main.search-config-overrides-v2.last_check", 1796027894);
    user_pref("services.settings.main.search-config-v2.last_check", 1796027894);
    user_pref("services.settings.main.search-config-v3.last_check", 1796027894);
    user_pref("services.settings.main.search-default-override-allowlist.last_check", 1796027894);
    user_pref("services.settings.main.search-telemetry-v2.last_check", 1796027894);
    user_pref("services.settings.main.sites-classification.last_check", 1796027894);
    user_pref("services.settings.main.third-party-cookie-blocking-exempt-urls.last_check", 1796027894);
    user_pref("services.settings.main.tippytop.last_check", 1796027894);
    user_pref("services.settings.main.top-sites.last_check", 1796027894);
    user_pref("services.settings.main.tracking-protection-lists.last_check", 1796027894);
    user_pref("services.settings.main.translations-models-v2.last_check", 1796027894);
    user_pref("services.settings.main.translations-models.last_check", 1796027894);
    user_pref("services.settings.main.translations-wasm-v2.last_check", 1796027894);
    user_pref("services.settings.main.translations-wasm.last_check", 1796027894);
    user_pref("services.settings.main.url-classifier-exceptions.last_check", 1796027894);
    user_pref("services.settings.main.url-classifier-skip-urls.last_check", 1796027894);
    user_pref("services.settings.main.url-parser-default-unknown-schemes-interventions.last_check", 1796027894);
    user_pref("services.settings.main.urlbar-persisted-search-terms.last_check", 1796027894);
    user_pref("services.settings.main.webcompat-interventions.last_check", 1796027894);
    user_pref("services.settings.main.websites-with-shared-credential-backends.last_check", 1796027894);
    user_pref("services.settings.security-state.cert-revocations.last_check", 1796027894);
    user_pref("services.settings.security-state.intermediates.last_check", 1796027894);
    user_pref("services.settings.security-state.onecrl.last_check", 1796027894);
    user_pref("services.sync.clients.lastSync", "0");
    user_pref("services.sync.declinedEngines", "");
    user_pref("services.sync.engine.addresses.available", true);
    user_pref("services.sync.globalScore", 0);
    user_pref("services.sync.nextSync", 0);
    user_pref("sidebar.backupState", "{\"command\":\"\",\"panelOpen\":false,\"bookmarksExpandedFolders\":[],\"launcherWidth\":0,\"launcherExpanded\":false,\"launcherVisible\":false,\"pinnedTabsHeight\":0,\"collapsedPinnedTabsHeight\":0,\"toolsHeight\":0,\"collapsedToolsHeight\":0}");
    user_pref("sidebar.main.tools", "opentabs,bookmarks,aichat,history,syncedtabs,passwords");
    user_pref("sidebar.newTool.migration.passwords", "{\"visibilityPref\":\"browser.contextual-password-manager.enabled\",\"alreadyShown\":true}");
    user_pref("sidebar.notification.badge.aichat", true);
    user_pref("sidebar.visibility", "hide-on-close");
    user_pref("signon.rustMirror.migrationNeeded", true);
    user_pref("signon.storage.rust.active", true);
    user_pref("storage.vacuum.last.content-prefs.sqlite", 1793633703);
    user_pref("storage.vacuum.last.index", 2);
    user_pref("storage.vacuum.last.places.sqlite", 1793447050);
    user_pref("toolkit.profiles.machineID", "334499b4117b5b61f7b7e8b0cc7ebd132d281847");
    user_pref("toolkit.profiles.newProfileSubmitted", true);
    user_pref("toolkit.profiles.storeID", "3b76edcc");
    user_pref("toolkit.startup.last_success", 1796036050);
    user_pref("toolkit.telemetry.cachedClientID", "f7cd1f9d-d22d-4856-9efe-4fb035fc068c");
    user_pref("toolkit.telemetry.cachedProfileGroupID", "add84724-6470-4560-93a9-81cfe67c794b");
    user_pref("toolkit.telemetry.previousBuildID", "20261125025455");
    user_pref("toolkit.telemetry.reportingpolicy.firstRun", false);
    user_pref("trailhead.firstrun.didSeeAboutWelcome", true);
    INNER_EOF
    
    echo "Applied custom preferences to $PROFILE_DIR/user.js"
}



oldstuff(){
    #create system-wide conf for scrollbars, backspace, and middle-click autoscroll
    sudo mkdir -p /usr/lib/firefox/defaults/pref
    
    sudo tee /usr/lib/firefox/defaults/pref/autoconfig.js > /dev/null << 'EOF'
    pref("general.config.filename", "firefox.cfg");
    pref("general.config.obscure_value", 0);
    EOF
    
    sudo tee /usr/lib/firefox/firefox.cfg > /dev/null << 'EOF'
    // Firefox AutoConfig - System-wide custom preferences
    defaultPref("widget.gtk.overlay-scrollbars.enabled", true);
    defaultPref("widget.non-native-theme.scrollbar.size.override", 18);
    defaultPref("widget.non-native-theme.scrollbar.style", 4);
    defaultPref("browser.backspace_action", 1);
    defaultPref("general.autoScroll", true);
    EOF
}

