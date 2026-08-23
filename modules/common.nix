{ pkgs, ... }:

{
  # fastfetch: system-info fetch tool (logo + specs) on EVERY host
  # (t480, t480-vm, padslim3). common.nix is imported by all hosts, so this
  # is the single DRY place for it. fastfetch has no Home Manager module, so
  # the NixOS-level environment.systemPackages is the correct declarative path.
  environment.systemPackages = with pkgs; [
    fastfetch
  ];

  # Modules shared by every host. Host-specific files (hosts/<name>/default.nix)
  # add only what is unique to them (hardware, printing, bootloader, etc.).
  imports = [
    # System-level shared modules
    ./system/boot.nix
    ./system/networking.nix
    ./system/users.nix
    ./system/locale.nix
    ./system/nix.nix
    ./system/editor.nix
    ./system/desktop/kde.nix

    # Services available on every host (previously orphaned modules)
    ./system/services/ssh.nix
    ./system/services/docker.nix
    ./system/services/9router.nix
  ];
}
