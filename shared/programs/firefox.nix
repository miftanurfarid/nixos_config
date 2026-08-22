{ pkgs, ... }:

let
  bitwardenId = "{446900e4-71c2-419f-a6a7-df9c091b35d9}";
  bitwardenAddon = pkgs.fetchFirefoxAddon {
    name = "bitwarden-password-manager";
    url = "https://addons.mozilla.org/firefox/downloads/file/4970633/bitwarden_password_manager-2026.8.0.xpi";
    hash = "sha256-mJ7jPxkymvH8FV3Ou3+QpRenJZzqS/vdZgkj0lp9Rlo=";
    fixedExtid = bitwardenId;
  };
in
{
  programs.firefox = {
    enable = true;
    policies.ExtensionSettings.${bitwardenId} = {
      installation_mode = "force_installed";
      install_url = "file://${bitwardenAddon}/share/mozilla/extensions/{ec8030f7-c20a-464f-9b0e-13a3a9e97384}/${bitwardenId}.xpi";
    };
    profiles.default = {
      id = 0;
      isDefault = true;
      settings = {
        "extensions.autoDisableScopes" = 0;
        "extensions.enabledScopes" = 15;
      };
      extensions.packages = [ bitwardenAddon ];
    };
  };
}
