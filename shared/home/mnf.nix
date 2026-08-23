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
    # Google's TUI agent client (binary: agy). mnf-only, same scope as rclone.
    # Unfree, but allowUnfree is already set on the mnf hosts.
    antigravity-cli
    # PDF command-line utilities (pdftotext, pdftoppm, pdfinfo, ...).
    # mnf-only, same scope as rclone.
    poppler-utils
    # --- Disertasi / Python tooling ---
    # Editor (FOSS VSCodium; Jupyter/Python/LaTeX extensions via Open VSX).
    vscodium
    # Base Python + fast project env manager (uv handles per-project deps,
    # including jupyter/ipkernel: `uv add jupyter ipykernel` in each project).
    python312
    uv
    # TeX Live (small scheme) for building LaTeX disertasi to PDF.
    texlive.combined.scheme-small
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

    # VSCodium settings (declarative). Use a Nerd Font for the integrated
    # terminal so glyphs like the git-branch symbol () and prompt arrows
    # render instead of tofu boxes. Editor font also set to the Nerd Font for
    # consistency with kitty/Konsole.
    ".config/VSCodium/User/settings.json".text = ''
      {
        "editor.fontFamily": "JetBrainsMono Nerd Font",
        "editor.fontLigatures": true,
        "terminal.integrated.fontFamily": "JetBrainsMono Nerd Font",
        "terminal.integrated.fontSize": 10,
        "terminal.integrated.defaultProfile.linux": "zsh",
        "files.defaultLanguage": "markdown",
        "workbench.colorTheme": "Gruvbox Dark Hard"
      }
    '';
  };
}
