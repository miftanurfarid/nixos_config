{ config, pkgs, ... }:

{
  # Networking configuration
  networking.networkmanager.enable = true;
  
  # Firewall
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # networking.firewall.enable = false;
}
