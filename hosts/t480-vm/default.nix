{ config, pkgs, ... }:

{
  imports = [
    ./configuration.nix
    ./hardware-configuration.nix
    ../../modules/system/boot.nix
    ../../modules/system/networking.nix
    ../../modules/system/users.nix
    ../../modules/system/locale.nix
    ../../modules/system/nix.nix
    ../../modules/system/editor.nix
    ../../modules/system/desktop/kde.nix
    ../../modules/system/services/printing.nix
    ../../modules/hardware/audio.nix
  ];

  home-manager.useGlobalPkgs = true;
  home-manager.useUserPackages = true;

  # Bootloader - GRUB for VM (not UEFI)
  boot.loader.grub.enable = true;
  boot.loader.grub.device = "/dev/sda";
  boot.loader.grub.useOSProber = true;

  networking.hostName = "t480-vm";
  
  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;
  
  users.users.mnf = {
    isNormalUser = true;
    description = "Mifta Nur Farid";
    extraGroups = [ "wheel" "networkmanager" ];
    shell = pkgs.zsh;  # Set Zsh as default shell
  };

  # Enable Zsh system-wide (required before users shell is set)
  programs.zsh.enable = true;

  system.stateVersion = "26.05";
}
