<div align="center">

# 🚀 NixOS Configuration

[![NixOS](https://img.shields.io/badge/NixOS-26.05-blue.svg?style=flat-square&logo=nixos&logoColor=white)](https://nixos.org)
[![Flakes](https://img.shields.io/badge/Nix_Flakes-enabled-informational.svg?style=flat-square&logo=nixos&logoColor=white)](https://nixos.wiki/wiki/Flakes)
[![Home Manager](https://img.shields.io/badge/Home_Manager-enabled-orange.svg?style=flat-square)](https://github.com/nix-community/home-manager)
[![License](https://img.shields.io/badge/License-MIT-yellow.svg?style=flat-square)](LICENSE)

*Konfigurasi NixOS modular dengan Flake dan Home Manager untuk multiple hosts*

[Features](#features) • [Struktur](#struktur-direktori) • [Quick Start](#quick-start) • [Hosts](#hosts)

</div>

---

## 📋 Features

- ✨ **Flake-based** - Reproducible dan declarative configuration
- 🏠 **Home Manager** - Per-user environment management  
- 🔧 **Modular** - Reusable modules untuk system dan hardware
- 🖥️ **Multi-host** - Support untuk laptops dan VMs
- 🎨 **KDE Plasma** - Modern desktop environment with Wayland support
- 🔋 **Laptop optimized** - TLP, thermald, power management

## 🖥️ Hosts

| Hostname | Type | User | Description |
|----------|------|------|-------------|
| `t480` | Laptop | `mnf` | ThinkPad T480 - Main development machine |
| `padslim3` | Laptop | `nh` | Lenovo Ideapad Slim 3 - Secondary laptop |
| `t480-vm` | VM | `mnf` | Virtual machine for testing |

## 📁 Struktur Direktori

```
nixos_config/
├── flake.nix                 # Entry point flake
├── flake.lock                # Lock file untuk reproducibility
├── hosts/                    # Konfigurasi per-host
│   ├── padslim3/
│   ├── t480/
│   └── t480-vm/
├── modules/                  # Module sistem yang bisa direuse
│   ├── system/              # System-level modules
│   │   ├── boot.nix
│   │   ├── networking.nix
│   │   ├── desktop/         # Desktop environments
│   │   └── services/        # System services
│   └── hardware/            # Hardware-specific modules
│       ├── audio.nix
│       ├── bluetooth.nix
│       ├── graphics.nix
│       └── laptop.nix
├── home/                     # Home Manager entry per-user (thin wrappers)
│   ├── nh/home.nix          #   imports shared/home/common + shared/home/nh
│   └── mnf/home.nix         #   imports shared/home/common + shared/home/mnf
├── shared/                   # Konfigurasi shared
│   ├── home/                # HM program layers
│   │   ├── common.nix       #   apps untuk SEMUA host (git, nvim, zsh, kitty, firefox, hermes, kate)
│   │   ├── mnf.nix          #   apps khusus t480 & t480-vm (desktop-apps: chrome, libreoffice)
│   │   └── nh.nix           #   apps khusus padslim3 (kosong, isi nanti)
│   └── programs/            #   definisi per-program (git.nix, neovim.nix, ...)
└── overlays/                 # Nixpkgs overlays
```

## 🚀 Quick Start

### Prerequisites

- NixOS 26.05 atau lebih baru
- Nix Flakes enabled

### Clone Repository

```bash
git clone <your-repo-url> ~/nixos_config
cd ~/nixos_config
```

### Rebuild Sistem

```bash
# Untuk padslim3
sudo nixos-rebuild switch --flake .#padslim3

# Untuk t480
sudo nixos-rebuild switch --flake .#t480

# Untuk t480-vm
sudo nixos-rebuild switch --flake .#t480-vm
```

### Update Dependencies

```bash
# Update semua inputs
nix flake update

# Update input tertentu
nix flake lock --update-input nixpkgs
```

## 🛠️ Development

### Testing (tanpa switch)

```bash
sudo nixos-rebuild test --flake .#padslim3
```

### Build tanpa activate

```bash
nixos-rebuild build --flake .#padslim3
```

### Validasi Konfigurasi

```bash
# Check syntax dan dependencies
nix flake check

# Show available outputs
nix flake show

# Show flake metadata
nix flake metadata
```

## 📦 Module System

Konfigurasi ini menggunakan sistem modular untuk memudahkan maintenance dan reusability:

### System Modules
- **boot.nix** - Bootloader configuration
- **networking.nix** - Network dan firewall
- **users.nix** - User management
- **locale.nix** - Timezone dan locale (Asia/Jakarta)

### Desktop Environments
- **kde.nix** - KDE Plasma 6 Desktop Environment

### Hardware Modules
- **audio.nix** - PipeWire audio stack
- **bluetooth.nix** - Bluetooth support
- **graphics.nix** - GPU drivers (Intel/NVIDIA/AMD)
- **laptop.nix** - Laptop optimizations (TLP, thermald)

### Services
- **ssh.nix** - OpenSSH server
- **docker.nix** - Docker containerization
- **printing.nix** - CUPS printing

## 🏡 Home Manager

Home Manager digunakan untuk per-user configuration:

```nix
# Contoh: home/nh/home.nix
{
  home.username = "nh";
  home.homeDirectory = "/home/nh";
  
  imports = [
    ./packages.nix
    ../../shared/programs/git.nix
    ../../shared/programs/neovim.nix
    ../../shared/programs/zsh.nix
  ];
  
  home.stateVersion = "24.05";
  programs.home-manager.enable = true;
}
```

## 📝 Customization

### Menambah Host Baru

1. Buat folder di `hosts/new-hostname/`
2. Copy `configuration.nix` dan `hardware-configuration.nix`
3. Buat `default.nix` dengan imports yang sesuai
4. Tambahkan entry di `flake.nix`:

```nix
new-hostname = nixpkgs.lib.nixosSystem {
  system = "x86_64-linux";
  modules = [ ./hosts/new-hostname ];
};
```

### Menambah User Baru

1. Buat folder di `home/new-user/`
2. Buat `home.nix` dan `packages.nix`
3. Update `flake.nix` untuk include user baru

## 🔧 Troubleshooting

### Rebuild Gagal

```bash
# Verbose output
sudo nixos-rebuild switch --flake .#padslim3 --show-trace

# Rollback ke generasi sebelumnya
sudo nixos-rebuild switch --rollback
```

### Flake Lock Issues

```bash
# Regenerate lock file
rm flake.lock
nix flake lock
```

## 📦 Package Channels

Repository ini menggunakan **nixos-unstable** untuk mendapatkan package terbaru.

Untuk informasi lengkap tentang:
- Cara mix stable & unstable packages
- Per-package override
- Channel management

Lihat [docs/PACKAGE_CHANNELS.md](docs/PACKAGE_CHANNELS.md)

## 📚 Resources

- [NixOS Manual](https://nixos.org/manual/nixos/stable/)
- [Home Manager Manual](https://nix-community.github.io/home-manager/)
- [Nix Flakes Wiki](https://nixos.wiki/wiki/Flakes)
- [MyNixOS - Search Options](https://mynixos.com/)
- [Nix Package Search](https://search.nixos.org/packages)

## 📄 License

MIT License - feel free to use this configuration as a template for your own setup.

---

<div align="center">

**⭐ Star this repo if you find it useful!**

Made with ❤️ using [NixOS](https://nixos.org)

</div>
