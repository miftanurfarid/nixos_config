{ pkgs, nurAddons, ... }:

let
  # Hoxx VPN Proxy is not in NUR. We download the .xpi straight from AMO with
  # fetchurl (NOT fetchFirefoxAddon): fetchFirefoxAddon re-signs the archive
  # with the NixOS key, which makes Firefox reject it (signature mismatch), so
  # it never appears in about:addons. fetchurl keeps the original Mozilla
  # signature intact. We then wrap it into the Firefox toolkit extensions path
  # (share/mozilla/extensions/{ec8030f7-...}/) that Home Manager's builder
  # reads — the same layout NUR's add-ons use. Fully declarative, no runtime
  # fetch. Metadata from
  # https://addons.mozilla.org/api/v5/addons/addon/hoxx-vpn-proxy/
  hoxxRaw = pkgs.fetchurl {
    name = "hoxx-vpn-proxy.xpi";
    url = "https://addons.mozilla.org/firefox/downloads/file/4418789/hoxx_vpn_proxy-3.50.8.xpi";
    hash = "sha256-1JtixJ/6YB3nPzMMloZlRH4yDS9XMd9lceCrEP7xqMs=";
  };
  hoxxAddon = pkgs.runCommand "hoxx-vpn-proxy-wrapped" { } ''
    mkdir -p "$out/share/mozilla/extensions/{ec8030f7-c20a-464f-9b0e-13a3a9e97384}"
    cp "${hoxxRaw}" "$out/share/mozilla/extensions/{ec8030f7-c20a-464f-9b0e-13a3a9e97384}/@hoxx-vpn.xpi"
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
