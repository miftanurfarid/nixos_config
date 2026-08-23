{
  description = "NixOS Configuration with Home Manager";

  inputs = {
    # Use unstable branch for latest packages
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    # Alternative: use stable release
    # nixpkgs.url = "github:nixos/nixpkgs/nixos-24.11";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    hermes-agent = {
      url = "github:NousResearch/hermes-agent";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # NUR provides Firefox extension packages (firefox-addons repo).
    nur = {
      url = "github:nix-community/NUR";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, home-manager, hermes-agent, nur, ... }@inputs:
    let
      # Firefox add-on packages from NUR's firefox-addons repo.
      nurAddons = nur.legacyPackages.x86_64-linux.repos.rycee.firefox-addons;

      # Local package set (built from ./pkgs) using the same pinned nixpkgs.
      # Exposed both as a flake output (`.#9router`) and injected into the
      # system package set via an overlay so services can use pkgs."9router".
      localPkgs = import ./pkgs { pkgs = nixpkgs.legacyPackages.x86_64-linux; };

      # Build a host configuration with the shared Home Manager wiring.
      # Each host still owns its own hardware/user definition in
      # hosts/<name>/default.nix, so only the user name varies here.
      mkHost = name: user: nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ./hosts/${name}
          home-manager.nixosModules.home-manager
          {
            # Expose local packages (e.g. 9router) to all modules.
            _module.args.localPkgs = localPkgs;
            nixpkgs.overlays = [ (final: prev: { "9router" = prev.callPackage ./pkgs/9router { nodejs = prev.nodejs_24; }; }) ];

            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.backupFileExtension = "backup";
            home-manager.sharedModules = [ hermes-agent.homeManagerModules.default ];
            home-manager.users.${user} = import ./home/${user}/home.nix;
            # Expose NUR firefox-addons to Home Manager modules.
            home-manager.extraSpecialArgs.nurAddons = nurAddons;
          }
        ];
      };
    in {
      # Local packages exposed as flake outputs (built via `nix build .#9router`).
      packages.x86_64-linux."9router" = localPkgs."9router";

      nixosConfigurations = {
        # Laptop padslim3 - user: nh
        padslim3 = mkHost "padslim3" "nh";

        # Laptop t480 - user: mnf
        t480 = mkHost "t480" "mnf";

        # Virtual Machine t480-vm - user: mnf
        t480-vm = mkHost "t480-vm" "mnf";
      };

      # Standalone Home Manager configs (no NixOS system needed).
      # Useful to validate/edit the user environment independent of the host,
      # and to run `home-manager` builds without a full system rebuild.
      homeConfigurations = {
        mnf = home-manager.lib.homeManagerConfiguration {
          pkgs = nixpkgs.legacyPackages.x86_64-linux;
          modules = [
            { nixpkgs.config.allowUnfree = true; }
            ./home/mnf/home.nix
            hermes-agent.homeManagerModules.default
          ];
          extraSpecialArgs = { inherit nurAddons; };
        };
        nh = home-manager.lib.homeManagerConfiguration {
          pkgs = nixpkgs.legacyPackages.x86_64-linux;
          modules = [
            { nixpkgs.config.allowUnfree = true; }
            ./home/nh/home.nix
            hermes-agent.homeManagerModules.default
          ];
          extraSpecialArgs = { inherit nurAddons; };
        };
      };
    };
}
