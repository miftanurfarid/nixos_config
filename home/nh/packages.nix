{ config, pkgs, ... }:

{
  # User-specific packages for nh
  home.packages = with pkgs; [
    kdePackages.kate
    kitty-themes
  ];
}
