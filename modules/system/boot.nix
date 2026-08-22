{ config, pkgs, ... }:

{
  # Boot configuration yang bisa dishare antar host
  # Default: GRUB for BIOS/legacy boot (works better in VMs)
  # For UEFI systems (real laptops/desktops), override in host-specific config
  # by importing a file that sets boot.loader.systemd-boot.enable = true;
  boot.loader.grub.enable = true;
  boot.loader.grub.useOSProber = true;
}
