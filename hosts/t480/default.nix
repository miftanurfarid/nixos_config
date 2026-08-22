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
    ../../modules/hardware/laptop.nix
    ../../modules/hardware/audio.nix
    ../../modules/hardware/bluetooth.nix
  ];

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;
  
  users.users.mnf = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" ];
    shell = pkgs.zsh;  # Set Zsh as default shell
  };

  # Enable Zsh system-wide (required before users shell is set)
  programs.zsh.enable = true;

  system.stateVersion = "26.05";
}
