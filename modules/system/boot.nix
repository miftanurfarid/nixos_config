{ config, pkgs, ... }:

{
  # Boot configuration yang bisa dishare antar host
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
}
