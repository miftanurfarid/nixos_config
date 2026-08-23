{ pkgs, ... }:

{
  # Apps specific to the mnf machines (t480 + t480-vm).
  # These are the dev/testing extras NOT needed on the casual padslim3.
  imports = [
    ../../shared/programs/kitty.nix
    ../../shared/programs/hermes-agent.nix
    ../../shared/programs/zsh-eza.nix
  ];

  # Modern ls replacement (Rust). mnf-specific dev tooling.
  home.packages = with pkgs; [
    eza
    # Nerd Font required so terminal glyphs (eza icons, spaceship prompt) render
    # instead of tofu boxes. Adding to home.packages registers it with fontconfig.
    nerd-fonts.jetbrains-mono
    # Cloud sync CLI (Google Drive, S3, etc.). mnf-only: covers t480 + t480-vm,
    # excludes padslim3 (user nh). No Home Manager module, so home.packages is
    # the declarative path.
    rclone
  ];

  # Copy custom kitty theme (referenced by shared/programs/kitty.nix) and the
  # Konsole Gruvbox Dark Hard color scheme + profile (declarative; Konsole has
  # no Home Manager module, so we place the files where Konsole reads them).
  # konsolerc makes the mnf profile the default so the Gruvbox scheme applies
  # on launch instead of Konsole's built-in light profile.
  home.file = {
    ".config/kitty/gruvbox-dark.conf".source = ../../shared/programs/gruvbox-dark.conf;
    ".local/share/konsole/gruvbox-dark-hard.colorscheme".source = ../../shared/programs/gruvbox-dark-hard.colorscheme;
    ".local/share/konsole/mnf.profile".source = ../../shared/programs/konsole-mnf.profile;
    ".config/konsolerc".source = ../../shared/programs/konsolerc;

    # rclone remote scaffolding (declarative). Only the remote NAMES and type
    # are declared here — NO client_id/secret/token, so nothing secret lands
    # in git. Uses rclone's built-in OAuth client (no custom credentials).
    # After `home-manager switch`, run once per remote to complete OAuth login:
    #   rclone config reconnect gdrive_work:
    #   rclone config reconnect gdrive_personal:
    # The resulting token is written to the live rclone.conf outside this repo.
    ".config/rclone/rclone.conf".text = ''
      [gdrive_work]
      type = drive
      scope = drive

      [gdrive_personal]
      type = drive
      scope = drive
    '';
  };
}
