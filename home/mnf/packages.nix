{ config, pkgs, ... }:

{
  # User-specific packages for mnf
  home.packages = with pkgs; [
    kdePackages.kate
    kitty-themes
  ];
}
