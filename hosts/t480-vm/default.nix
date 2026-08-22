{ config, pkgs, ... }:

{
  imports = [
    ./configuration.nix
    ./hardware-configuration.nix
    ../../modules/system/boot.nix
    ../../modules/system/networking.nix
    ../../modules/system/users.nix
    ../../modules/system/locale.nix
    ../../modules/system/desktop/kde.nix
    ../../modules/hardware/audio.nix
    # VM tidak perlu laptop-specific modules (TLP, thermald)
  ];

  networking.hostName = "t480-vm";
  
  users.users.mnf = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
  };

  system.stateVersion = "24.05";
}
