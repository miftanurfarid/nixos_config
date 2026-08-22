{ config, pkgs, ... }:

{
  # Firefox enabled system-wide
  programs.firefox.enable = true;

  # Firefox profile configuration via Home Manager
  home-manager.users.mnf = {
    programs.firefox = {
      enable = true;
      profiles = {
        "default" = {
          extensions = with pkgs.firefox-addons; [
            # Auto Tab Discard
            (pkgs.fetchFirefoxAddon {
              name = "auto-tab-discard";
              url = "https://addons.mozilla.org/firefox/downloads/file/4962080/auto_tab_discard-0.7.2.xpi";
              sha256 = "sha256-ff0ed41080d4596a3577e1751b6a5780ab4672114ca91b79accf024083a80d3b";
            })
            # Bitwarden Password Manager
            (pkgs.fetchFirefoxAddon {
              name = "bitwarden-password-manager";
              url = "https://addons.mozilla.org/firefox/downloads/file/4970633/bitwarden_password_manager-2026.8.0.xpi";
              sha256 = "sha256-989ee33f19329af1fc155dcebb7f90a517a7259cea4bfbdd660923d25a7d465a";
            })
            # Hoxx VPN Proxy
            (pkgs.fetchFirefoxAddon {
              name = "hoxx-vpn-proxy";
              url = "https://addons.mozilla.org/firefox/downloads/file/4418789/hoxx_vpn_proxy-3.50.8.xpi";
              sha256 = "sha256-d49b62c49ffa601de73f330c968665447e320d2f5731df6571e0ab10fef1a8cb";
            })
            # uBlock Origin
            (pkgs.fetchFirefoxAddon {
              name = "ublock-origin";
              url = "https://addons.mozilla.org/firefox/downloads/file/4940584/ublock_origin-1.73.0.xpi";
              sha256 = "sha256-bccc51a773150af4af6e1fd62c7bfdeb7238b79ff2381b998fa9f2e38f64786a";
            })
            # Zotero Connector
            (pkgs.fetchFirefoxAddon {
              name = "zotero-connector";
              url = "https://www.zotero.org/download/connectors/latest/xpi";
              sha256 = "sha256-759c40e792928365a4bd06728dcdc3c42a3ff33c7a937bf2eeb6d6d12cd39b7e";
            })
          ];
          settings = {
            "browser.startup.homepage" = "https://start.duckduckgo.com";
            "browser.newtabpage.enabled" = false;
          };
        };
      };
    };
  };

  # For other users
  home-manager.users.nh = {
    programs.firefox = {
      enable = true;
      profiles = {
        "default" = {
          extensions = with pkgs.firefox-addons; [
            (pkgs.fetchFirefoxAddon {
              name = "auto-tab-discard";
              url = "https://addons.mozilla.org/firefox/downloads/file/4962080/auto_tab_discard-0.7.2.xpi";
              sha256 = "sha256-ff0ed41080d4596a3577e1751b6a5780ab4672114ca91b79accf024083a80d3b";
            })
            (pkgs.fetchFirefoxAddon {
              name = "bitwarden-password-manager";
              url = "https://addons.mozilla.org/firefox/downloads/file/4970633/bitwarden_password_manager-2026.8.0.xpi";
              sha256 = "sha256-989ee33f19329af1fc155dcebb7f90a517a7259cea4bfbdd660923d25a7d465a";
            })
            (pkgs.fetchFirefoxAddon {
              name = "hoxx-vpn-proxy";
              url = "https://addons.mozilla.org/firefox/downloads/file/4418789/hoxx_vpn_proxy-3.50.8.xpi";
              sha256 = "sha256-d49b62c49ffa601de73f330c968665447e320d2f5731df6571e0ab10fef1a8cb";
            })
            (pkgs.fetchFirefoxAddon {
              name = "ublock-origin";
              url = "https://addons.mozilla.org/firefox/downloads/file/4940584/ublock_origin-1.73.0.xpi";
              sha256 = "sha256-bccc51a773150af4af6e1fd62c7bfdeb7238b79ff2381b998fa9f2e38f64786a";
            })
            (pkgs.fetchFirefoxAddon {
              name = "zotero-connector";
              url = "https://www.zotero.org/download/connectors/latest/xpi";
              sha256 = "sha256-759c40e792928365a4bd06728dcdc3c42a3ff33c7a937bf2eeb6d6d12cd39b7e";
            })
          ];
          settings = {
            "browser.startup.homepage" = "https://start.duckduckgo.com";
            "browser.newtabpage.enabled" = false;
          };
        };
      };
    };
  };
}
