{ config, pkgs, ... }:

{
  # Docker
  virtualisation.docker.enable = true;
  
  # Add users to docker group in host-specific config
  # users.users.<username>.extraGroups = [ "docker" ];
}
