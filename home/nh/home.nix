{ config, pkgs, ... }:

{
  home.username = "nh";
  home.homeDirectory = "/home/nh";

  imports = [
    ../../shared/home/common.nix
    ../../shared/home/nh.nix
  ];

  home.stateVersion = "26.05";
  programs.home-manager.enable = true;
}
