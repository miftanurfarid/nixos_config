{ config, pkgs, ... }:

{
  # GNOME Desktop Environment
  services.xserver.enable = true;
  services.xserver.displayManager.gdm.enable = true;
  services.xserver.desktopManager.gnome.enable = true;
  
  # GNOME-specific packages
  environment.gnome.excludePackages = (with pkgs; [
    # Exclude unwanted GNOME apps
    # gnome-photos
    # gnome-tour
  ]);
}
