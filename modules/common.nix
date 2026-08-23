{ ... }:

{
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
