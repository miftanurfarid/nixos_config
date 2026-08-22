{ config, pkgs, ... }:

{
  # Hyprland Wayland Compositor
  programs.hyprland.enable = true;
  
  # Optional: enable XDG portal for screen sharing
  xdg.portal.enable = true;
  xdg.portal.extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
}
