{ pkgs, ... }:

{
  programs.firefox = {
    enable = true;
    profiles.default.extensions.packages = with pkgs; [
      (fetchFirefoxAddon {
        name = "bitwarden-password-manager";
        url = "https://addons.mozilla.org/firefox/downloads/file/4970633/bitwarden_password_manager-2026.8.0.xpi";
        hash = "sha256-mJ7jPxkymvH8FV3Ou3+QpRenJZzqS/vdZgkj0lp9Rlo=";
        fixedExtid = "{446900e4-71c2-419f-a6a7-df9c091b35d9}";
      })
    ];
  };
}
