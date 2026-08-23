{ config, pkgs, ... }:

{
  imports = [
    ./configuration.nix
    ./hardware-configuration.nix
    ../../modules/common.nix
    ../../modules/system/services/printing.nix
  ];

  # 9Router AI gateway (mnf only) — runs as the mnf user on localhost:20128.
  services."9router".enable = true;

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
    extraGroups = [ "wheel" "networkmanager" "docker" ];
    shell = pkgs.zsh;  # Set Zsh as default shell
  };

  # Enable Zsh system-wide (required before users shell is set)
  programs.zsh.enable = true;

  system.stateVersion = "26.05";
}
