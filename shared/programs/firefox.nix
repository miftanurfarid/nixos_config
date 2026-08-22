{ config, pkgs, ... }:

{
  # Firefox enabled system-wide
  programs.firefox.enable = true;

  # Firefox profile configuration
  programs.firefox.profiles = {
    "default" = {
      # Create extensions directory
      extensions = with pkgs; [
        # Auto Tab Discard
        (let
          xpi = fetchurl {
            url = "https://addons.mozilla.org/firefox/downloads/file/4962080/auto_tab_discard-0.7.2.xpi";
            sha256 = "sha256-ff0ed41080d4596a3577e1751b6a5780ab4672114ca91b79accf024083a80d3b";
          };
        in
          {
            name = "auto-tab-discard@kairo.at.xpi";
            source = xpi;
          })
        # Bitwarden Password Manager
        (let
          xpi = fetchurl {
            url = "https://addons.mozilla.org/firefox/downloads/file/4970633/bitwarden_password_manager-2026.8.0.xpi";
            sha256 = "sha256-989ee33f19329af1fc155dcebb7f90a517a7259cea4bfbdd660923d25a7d465a";
          };
        in
          {
            name = "{446900e4-71c2-419f-a6a7-df9c091b35d9}.xpi";
            source = xpi;
          })
        # Hoxx VPN Proxy
        (let
          xpi = fetchurl {
            url = "https://addons.mozilla.org/firefox/downloads/file/4418789/hoxx_vpn_proxy-3.50.8.xpi";
            sha256 = "sha256-d49b62c49ffa601de73f330c968665447e320d2f5731df6571e0ab10fef1a8cb";
          };
        in
          {
            name = "extension@hoxx.vn.xpi";
            source = xpi;
          })
        # uBlock Origin
        (let
          xpi = fetchurl {
            url = "https://addons.mozilla.org/firefox/downloads/file/4940584/ublock_origin-1.73.0.xpi";
            sha256 = "sha256-bccc51a773150af4af6e1fd62c7bfdeb7238b79ff2381b998fa9f2e38f64786a";
          };
        in
          {
            name = "uBlock0@raymondhill.net.xpi";
            source = xpi;
          })
        # Zotero Connector
        (let
          xpi = fetchurl {
            url = "https://www.zotero.org/download/connectors/latest/xpi";
            sha256 = "sha256-759c40e792928365a4bd06728dcdc3c42a3ff33c7a937bf2eeb6d6d12cd39b7e";
          };
        in
          {
            name = "zotero@chnm.gmu.edu.xpi";
            source = xpi;
          })
      ];
      settings = {
        "browser.startup.homepage" = "https://start.duckduckgo.com";
        "browser.newtabpage.enabled" = false;
      };
    };
  };
}
