{ config, pkgs, ... }:

{
  # User-specific packages for nh
  home.packages = with pkgs; [
    # Add user-specific packages here
    # firefox
    # vscode
    # htop
  ];
}
