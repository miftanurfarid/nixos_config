{ config, pkgs, ... }:

{
  imports = [
    ./configuration.nix
    ./hardware-configuration.nix
    ../../modules/system/boot.nix
    ../../modules/system/networking.nix
    ../../modules/system/users.nix
    ../../modules/system/locale.nix
    ../../modules/hardware/laptop.nix
    # Tambahkan module lain sesuai kebutuhan
  ];

  networking.hostName = "padslim3";
  
  # User-specific
  users.users.nh = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" ];
  };

  system.stateVersion = "24.05"; # Sesuaikan
}
