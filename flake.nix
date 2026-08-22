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
    

  };

  outputs = { self, nixpkgs, home-manager, hermes-agent, ... }@inputs: {
    nixosConfigurations = {
      # Laptop padslim3 - user: nh
      padslim3 = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ./hosts/padslim3
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.backupFileExtension = "backup";
            home-manager.sharedModules = [ hermes-agent.homeManagerModules.default ];
            home-manager.users.nh = import ./home/nh/home.nix;
          }
        ];
      };

      # Laptop t480 - user: mnf
      t480 = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ./hosts/t480
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.backupFileExtension = "backup";
            home-manager.sharedModules = [ hermes-agent.homeManagerModules.default ];
            home-manager.users.mnf = import ./home/mnf/home.nix;
          }
        ];
      };

      # Virtual Machine t480-vm - user: mnf
      t480-vm = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ./hosts/t480-vm
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.backupFileExtension = "backup";
            home-manager.sharedModules = [ hermes-agent.homeManagerModules.default ];
            home-manager.users.mnf = import ./home/mnf/home.nix;
          }
        ];
      };
    };
  };
}
