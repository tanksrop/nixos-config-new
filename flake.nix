{
  description = "NixOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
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

  outputs = inputs@{ self, nixpkgs, home-manager, zen-browser, spicetify-nix, pbs, pelican-panel, ... }:
  let
    system = "x86_64-linux";
  in
  {
    nixosConfigurations = {
      desktop = nixpkgs.lib.nixosSystem {
        inherit system;

        specialArgs = {
          inherit self nixpkgs home-manager zen-browser spicetify-nix;
          inputs = inputs;
        };

        modules = [
          ./hosts/desktop
          pbs.nixosModules.proxmox-backup-server
          pelican-panel.nixosModules.pelican-panel
          pelican-panel.nixosModules.wings
          {
            nixpkgs.overlays = [
              pbs.overlays.default
            ];

            services.proxmox-backup-server = {
              enable = true;
              openFirewall = false;
            };
          }
        ];
      };
    };
  };
}

