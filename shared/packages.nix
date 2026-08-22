{ config, pkgs, ... }:

{
  # Shared packages across all systems
  # Minimal essential tools - add more packages in host-specific configs
  environment.systemPackages = with pkgs; [
    git
    neovim
  ];
}
