{ nurAddons, ... }:

{
  programs.firefox = {
    enable = true;

    # Firefox add-ons installed for every host/user (this file lives in
    # shared/home/common.nix). Three are provided by NUR's firefox-addons;
    # Hoxx VPN is not in NUR, so it is pulled straight from addons.mozilla.org
    # via the ExtensionSettings policy below.
    profiles.default = {
      extensions.packages = with nurAddons; [
        ublock-origin
        bitwarden
        auto-tab-discard
      ];
    };

    policies = {
      ExtensionSettings = {
        # Hoxx VPN Proxy — installed automatically from AMO on first launch.
        "ams@hoxx.com" = {
          installation_mode = "normal_installed";
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/hoxx-vpn-proxy/addon-693821-latest.xpi";
        };
      };
    };
  };
}
