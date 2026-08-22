# Package Channels & Unstable Usage

NixOS memungkinkan Anda menggunakan package dari berbagai channel secara bersamaan.

## Default Setup (Unstable)

Flake ini sudah menggunakan `nixos-unstable` sebagai default:

```nix
inputs = {
  nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
}
```

Semua package akan diambil dari unstable branch.

## Mix Stable & Unstable

### Cara 1: Dual Input (Recommended untuk Production)

```nix
# flake.nix
{
  inputs = {
    nixpkgs-stable.url = "github:nixos/nixpkgs/nixos-24.11";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs-stable, nixpkgs-unstable, ... }: {
    nixosConfigurations.padslim3 = nixpkgs-stable.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = {
        pkgs-unstable = import nixpkgs-unstable {
          system = "x86_64-linux";
          config.allowUnfree = true;
        };
      };
      modules = [ ./hosts/padslim3 ];
    };
  };
}
```

Kemudian di configuration.nix:

```nix
{ config, pkgs, pkgs-unstable, ... }:

{
  # System packages dari stable
  environment.systemPackages = with pkgs; [
    vim
    git
  ] ++ [
    # Specific packages dari unstable
    pkgs-unstable.firefox
    pkgs-unstable.vscode
  ];
}
```

### Cara 2: Overlay (Advanced)

Buat file `overlays/unstable-packages.nix`:

```nix
{ inputs, ... }:

final: prev: {
  unstable = import inputs.nixpkgs-unstable {
    system = final.system;
    config.allowUnfree = true;
  };
}
```

Kemudian gunakan:

```nix
environment.systemPackages = [
  pkgs.unstable.firefox
  pkgs.unstable.neovim
];
```

### Cara 3: Per-Package Override

```nix
{ config, pkgs, ... }:

let
  unstable = import <nixos-unstable> { config = { allowUnfree = true; }; };
in
{
  environment.systemPackages = [
    pkgs.vim        # dari channel default
    unstable.vscode # dari unstable
  ];
}
```

## Cek Versi Package

```bash
# Cek versi di unstable
nix search nixpkgs#firefox --json | jq -r '.["nixpkgs#firefox"].version'

# Cek versi di stable
nix search nixpkgs/nixos-24.11#firefox --json | jq -r '.["nixpkgs/nixos-24.11#firefox"].version'

# Search package
nix search nixpkgs firefox
```

## Update Channel

```bash
# Update semua inputs
nix flake update

# Update hanya unstable
nix flake lock --update-input nixpkgs

# Update ke commit tertentu
nix flake lock --override-input nixpkgs github:nixos/nixpkgs/<commit-hash>
```

## Pin Specific Version

Jika ingin pin package ke versi tertentu:

```nix
# flake.nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nixpkgs-2024-01.url = "github:nixos/nixpkgs/a1b2c3d4"; # commit hash
  };
}
```

## Trade-offs

### Unstable
**Pros:**
- Latest packages & features
- Bug fixes lebih cepat
- Support hardware terbaru

**Cons:**
- Kurang tested
- Bisa ada breaking changes
- Rebuild lebih sering

### Stable
**Pros:**
- Tested & reliable
- Breaking changes minimal
- Cocok untuk production

**Cons:**
- Package versi lama
- Bug fixes lambat

## Recommended Setup

Untuk **desktop/development**: 100% unstable
```nix
nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
```

Untuk **server/production**: Stable + selective unstable
```nix
nixpkgs.url = "github:nixos/nixpkgs/nixos-24.11";
nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";
```

## Config Saat Ini

Repository ini menggunakan **nixos-unstable** untuk semua package.
Cocok untuk use case development & latest features.
