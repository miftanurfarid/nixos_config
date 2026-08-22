{ config, pkgs, ... }:

{
  home.username = "mnf";
  home.homeDirectory = "/home/mnf";

  imports = [
    ./packages.nix
    ../../shared/programs/git.nix
    ../../shared/programs/neovim.nix
    ../../shared/programs/zsh.nix
  ];

  home.stateVersion = "24.05";
  programs.home-manager.enable = true;
}
