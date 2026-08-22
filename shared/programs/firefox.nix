{ pkgs, nurAddons, ... }:

let
  # Hoxx VPN Proxy is not packaged in NUR, so we fetch the .xpi directly from
  # AMO and wrap it the same way NUR does (placed under
  # share/mozilla/extensions/<id>/) so Home Manager's extension builder picks
  # it up. This keeps the install fully declarative — no runtime fetch, no
  # manual add. Metadata from
  # https://addons.mozilla.org/api/v5/addons/addon/hoxx-vpn-proxy/
  hoxxRaw = pkgs.fetchFirefoxAddon {
    name = "hoxx-vpn-proxy";
    url = "https://addons.mozilla.org/firefox/downloads/file/4418789/hoxx_vpn_proxy-3.50.8.xpi";
    hash = "sha256-1JtixJ/6YB3nPzMMloZlRH4yDS9XMd9lceCrEP7xqMs=";
    fixedExtid = "@hoxx-vpn";
  };
  hoxxAddon = pkgs.runCommandNoCC "hoxx-vpn-proxy-wrapped" { } ''
    # Home Manager's extension builder only reads extensions placed under the
    # Firefox toolkit ID subfolder, the same layout NUR uses for all add-ons.
    mkdir -p "$out/share/mozilla/extensions/{ec8030f7-c20a-464f-9b0e-13a3a9e97384}"
    cp "${hoxxRaw}/@hoxx-vpn.xpi" "$out/share/mozilla/extensions/{ec8030f7-c20a-464f-9b0e-13a3a9e97384}/@hoxx-vpn.xpi"
  '';
in
{
  programs.firefox = {
    enable = true;

    # Firefox add-ons installed for every host/user (this file lives in
    # shared/home/common.nix). Three come from NUR's firefox-addons; Hoxx is
    # fetched directly above. All are enabled via the enabledScopes setting.
    profiles.default = {
      id = 0;
      isDefault = true;

      # Without these, Firefox drops the bundled .xpi extensions into the
      # profile's extensions/ folder but keeps them DISABLED. Setting the
      # scopes makes them enabled on first launch.
      settings = {
        "extensions.autoDisableScopes" = 0;
        "extensions.enabledScopes" = 15;
      };

      extensions.packages = with nurAddons; [
        ublock-origin
        bitwarden
        auto-tab-discard
        hoxxAddon
      ];
    };
  };
}
