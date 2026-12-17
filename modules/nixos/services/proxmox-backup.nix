{ config, lib, inputs, ... }:

let
  cfg = config.my.services.proxmox-backup;
in
{
  imports = [ inputs.pbs.nixosModules.proxmox-backup-server ];

  options.my.services.proxmox-backup.enable =
    lib.mkEnableOption "Proxmox Backup Server";

  config = lib.mkIf cfg.enable {
    nixpkgs.overlays = [ inputs.pbs.overlays.default ];

    services.proxmox-backup-server = {
      enable = true;
      openFirewall = false;
    };
  };
}
