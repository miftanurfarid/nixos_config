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
    ../../modules/hardware/laptop.nix
    ../../modules/hardware/audio.nix
    ../../modules/hardware/bluetooth.nix
  ];

  networking.hostName = "t480";
  
  users.users.mnf = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" ];
  };

  system.stateVersion = "24.05";
}
