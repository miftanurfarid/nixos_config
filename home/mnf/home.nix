{ config, pkgs, ... }:

{
  home.username = "mnf";
  home.homeDirectory = "/home/mnf";

  imports = [
    ../../shared/home/common.nix
    ../../shared/home/mnf.nix
  ];

  home.stateVersion = "26.05";
  programs.home-manager.enable = true;
}
