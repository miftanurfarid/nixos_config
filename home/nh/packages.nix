{ config, pkgs, ... }:

{
  # User-specific packages for nh
  home.packages = with pkgs; [
    kdePackages.kate
  ];

  # Copy custom kitty theme to config directory
  home.file = {
    ".config/kitty/gruvbox-dark.conf".source = ../../shared/programs/gruvbox-dark.conf;
  };
}
