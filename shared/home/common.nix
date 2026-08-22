{ config, pkgs, ... }:

{
  # Programs & settings shared by EVERY host (mnf and nh alike)
  imports = [
    ../../shared/programs/git.nix
    ../../shared/programs/neovim.nix
    ../../shared/programs/zsh.nix
    ../../shared/programs/firefox.nix
    ../../shared/programs/desktop-apps.nix
  ];

  # KDE editor available on all hosts
  home.packages = with pkgs; [
    kdePackages.kate
  ];
}
