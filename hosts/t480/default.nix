{ config, pkgs, ... }:

{
  imports = [
    ./configuration.nix
    ./hardware-configuration.nix
    ../../modules/common.nix
    ../../modules/hardware/laptop.nix
    ../../modules/hardware/audio.nix
    ../../modules/hardware/bluetooth.nix
  ];

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  users.users.mnf = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" "docker" ];
    shell = pkgs.zsh;  # Set Zsh as default shell
  };

  # Enable Zsh system-wide (required before users shell is set)
  programs.zsh.enable = true;

  system.stateVersion = "26.05";
}
