{ config, pkgs, ... }:

{
  home.username = "mnf";
  home.homeDirectory = "/home/mnf";

  imports = [
    ./packages.nix
    ../../shared/programs/git.nix
    ../../shared/programs/neovim.nix
    ../../shared/programs/zsh.nix
    ../../shared/programs/firefox.nix
    ../../shared/programs/kitty.nix
  ];

  home.stateVersion = "26.05";
  programs.home-manager.enable = true;
}
