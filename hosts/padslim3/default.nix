{ config, pkgs, ... }:

{
  imports = [
    ./configuration.nix
    ./hardware-configuration.nix
    ../../modules/system/boot.nix
    ../../modules/system/networking.nix
    ../../modules/system/users.nix
    ../../modules/system/locale.nix
    ../../modules/system/editor.nix
    ../../modules/system/shell.nix
    ../../modules/system/desktop/kde.nix
    ../../modules/hardware/laptop.nix
    ../../modules/hardware/audio.nix
    ../../modules/hardware/bluetooth.nix
  ];

  networking.hostName = "padslim3";
  
  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;
  
  # User-specific
  users.users.nh = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" ];
    shell = pkgs.zsh;  # Set Zsh as default shell
  };

  system.stateVersion = "26.05";
}
