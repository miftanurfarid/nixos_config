{ config, pkgs, ... }:

{
  # Firefox profile configuration via Home Manager for user mnf
  home-manager.users.mnf = {
    programs.firefox = {
      enable = true;
      profiles = {
        "default" = {
          extensions = with pkgs; [
            (fetchFirefoxAddon {
              name = "auto-tab-discard";
              url = "https://addons.mozilla.org/firefox/downloads/file/4962080/auto_tab_discard-0.7.2.xpi";
              hash = "sha256-ff0ed41080d4596a3577e1751b6a5780ab4672114ca91b79accf024083a80d3b";
              fixedExtid = "auto-tab-discard@kairo.at";
            })
            (fetchFirefoxAddon {
              name = "bitwarden-password-manager";
              url = "https://addons.mozilla.org/firefox/downloads/file/4970633/bitwarden_password_manager-2026.8.0.xpi";
              hash = "sha256-989ee33f19329af1fc155dcebb7f90a517a7259cea4bfbdd660923d25a7d465a";
              fixedExtid = "{446900e4-71c2-419f-a6a7-df9c091b35d9}";
            })
            (fetchFirefoxAddon {
              name = "hoxx-vpn-proxy";
              url = "https://addons.mozilla.org/firefox/downloads/file/4418789/hoxx_vpn_proxy-3.50.8.xpi";
              hash = "sha256-d49b62c49ffa601de73f330c968665447e320d2f5731df6571e0ab10fef1a8cb";
              fixedExtid = "extension@hoxx.vn";
            })
            (fetchFirefoxAddon {
              name = "ublock-origin";
              url = "https://addons.mozilla.org/firefox/downloads/file/4940584/ublock_origin-1.73.0.xpi";
              hash = "sha256-bccc51a773150af4af6e1fd62c7bfdeb7238b79ff2381b998fa9f2e38f64786a";
              fixedExtid = "uBlock0@raymondhill.net";
            })
            (fetchFirefoxAddon {
              name = "zotero-connector";
              url = "https://www.zotero.org/download/connectors/latest/xpi";
              hash = "sha256-759c40e792928365a4bd06728dcdc3c42a3ff33c7a937bf2eeb6d6d12cd39b7e";
              fixedExtid = "zotero@chnm.gmu.edu";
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

  # Firefox profile configuration via Home Manager for user nh
  home-manager.users.nh = {
    programs.firefox = {
      enable = true;
      profiles = {
        "default" = {
          extensions = with pkgs; [
            (fetchFirefoxAddon {
              name = "auto-tab-discard";
              url = "https://addons.mozilla.org/firefox/downloads/file/4962080/auto_tab_discard-0.7.2.xpi";
              hash = "sha256-ff0ed41080d4596a3577e1751b6a5780ab4672114ca91b79accf024083a80d3b";
              fixedExtid = "auto-tab-discard@kairo.at";
            })
            (fetchFirefoxAddon {
              name = "bitwarden-password-manager";
              url = "https://addons.mozilla.org/firefox/downloads/file/4970633/bitwarden_password_manager-2026.8.0.xpi";
              hash = "sha256-989ee33f19329af1fc155dcebb7f90a517a7259cea4bfbdd660923d25a7d465a";
              fixedExtid = "{446900e4-71c2-419f-a6a7-df9c091b35d9}";
            })
            (fetchFirefoxAddon {
              name = "hoxx-vpn-proxy";
              url = "https://addons.mozilla.org/firefox/downloads/file/4418789/hoxx_vpn_proxy-3.50.8.xpi";
              hash = "sha256-d49b62c49ffa601de73f330c968665447e320d2f5731df6571e0ab10fef1a8cb";
              fixedExtid = "extension@hoxx.vn";
            })
            (fetchFirefoxAddon {
              name = "ublock-origin";
              url = "https://addons.mozilla.org/firefox/downloads/file/4940584/ublock_origin-1.73.0.xpi";
              hash = "sha256-bccc51a773150af4af6e1fd62c7bfdeb7238b79ff2381b998fa9f2e38f64786a";
              fixedExtid = "uBlock0@raymondhill.net";
            })
            (fetchFirefoxAddon {
              name = "zotero-connector";
              url = "https://www.zotero.org/download/connectors/latest/xpi";
              hash = "sha256-759c40e792928365a4bd06728dcdc3c42a3ff33c7a937bf2eeb6d6d12cd39b7e";
              fixedExtid = "zotero@chnm.gmu.edu";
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
