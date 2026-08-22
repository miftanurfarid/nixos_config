# NixOS Configuration

Konfigurasi NixOS modular dengan Flake dan Home Manager untuk 3 sistem:
- **padslim3** (laptop, user: nh)
- **t480** (laptop, user: mnf)
- **t480-vm** (virtual machine, user: mnf)

## Struktur Direktori

```
nixos_config/
├── flake.nix                 # Entry point flake
├── hosts/                    # Konfigurasi per-host
│   ├── padslim3/
│   ├── t480/
│   └── t480-vm/
├── modules/                  # Module sistem yang bisa direuse
│   ├── system/
│   └── hardware/
├── home/                     # Home Manager configs per-user
│   ├── nh/
│   └── mnf/
├── shared/                   # Konfigurasi shared
└── overlays/                 # Nixpkgs overlays
```

## Cara Pakai

### Rebuild Sistem

```bash
# Untuk padslim3
sudo nixos-rebuild switch --flake .#padslim3

# Untuk t480
sudo nixos-rebuild switch --flake .#t480

# Untuk t480-vm
sudo nixos-rebuild switch --flake .#t480-vm
```

### Update Flake

```bash
nix flake update
```

### Testing (tanpa switch)

```bash
sudo nixos-rebuild test --flake .#padslim3
```

### Build tanpa activate

```bash
nixos-rebuild build --flake .#padslim3
```

## Langkah Berikutnya

1. Copy configuration.nix dan hardware-configuration.nix dari masing-masing sistem ke folder hosts/ yang sesuai
2. Sesuaikan module yang diimport di hosts/*/default.nix
3. Customize shared programs di shared/programs/
4. Tambahkan packages yang dibutuhkan
5. Test rebuild

## Tips

- Gunakan `nix flake check` untuk validasi
- Gunakan `nix flake show` untuk melihat output yang tersedia
- Module di modules/ bisa dicampur-match sesuai kebutuhan per host
