{ config, pkgs, ... }:

{
  # Shared packages across all systems
  environment.systemPackages = with pkgs; [
    vim
    wget
    curl
    git
    htop
    neofetch
  ];
}
