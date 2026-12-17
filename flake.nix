{
  description = "NixOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
    import-tree.url = "github:denful/import-tree";
    zen-browser.url = "github:youwen5/zen-browser-flake";
    zen-browser.inputs.nixpkgs.follows = "nixpkgs";
    spicetify-nix.url = "github:Gerg-L/spicetify-nix";
    gpu-unlock.url = "github:JamDon2/gpu-unlock-nix";
    gpu-unlock.inputs.nixpkgs.follows = "nixpkgs";
    pbs.url = "github:AWildLeon/nixos-pbs";
    pbs.inputs.nixpkgs.follows = "nixpkgs";
    pelican-panel = {
      url = "github:mpeterson2/nix-pelican-panel";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs@{ nixpkgs, import-tree, ... }:
  let
    nixosModules = import-tree ./modules/nixos;
    homeModules = import-tree ./modules/home;

    mkHost = name: nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit inputs; };
      modules = [
        (./hosts + "/${name}")
        nixosModules
        inputs.home-manager.nixosModules.home-manager
        {
          home-manager.sharedModules = [ homeModules ];
          home-manager.extraSpecialArgs = { inherit inputs; };
        }
      ];
    };
  in
  {
    nixosConfigurations = {
      desktop = mkHost "desktop";
      # vm = mkHost "vm"; # hardware-configuration.nix is missing fileSystems."/"
    };
  };
}
