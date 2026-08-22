{ config, pkgs, ... }:

{
  # User-specific packages for mnf
  home.packages = with pkgs; [
    # Add user-specific packages here
    # firefox
    # vscode
    # htop
  ];
}
