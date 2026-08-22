{ config, pkgs, ... }:

{
  # Enable Zsh system-wide
  # Required when setting users.users.*.shell = pkgs.zsh
  programs.zsh.enable = true;
}
