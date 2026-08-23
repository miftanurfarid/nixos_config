{ pkgs, ... }:

{
  # Make `ls` use eza (modern Rust ls replacement) for the mnf user.
  # Wired in only via shared/home/mnf.nix, because eza is a mnf-specific
  # package (shared/home/mnf.nix home.packages) — other users (nh) don't
  # have it installed, so we must not expose this alias globally.
  # shellAliases is merged across modules by Home Manager, so this adds `ls`
  # without touching the existing `ll`/`update` aliases in shared/programs/zsh.nix.
  programs.zsh.shellAliases = {
    ls = "eza --icons=always";
  };
}
