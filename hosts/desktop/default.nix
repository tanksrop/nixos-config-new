{ ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../../profiles/desktop
  ];

  networking.hostName = "desktop";
  system.stateVersion = "26.11";

  # Host-specific hardware / services
  my.hardware.nvidia.enable = true;
  my.services.proxmox-backup.enable = true;

  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.configurationLimit = 30;
  boot.loader.efi.canTouchEfiVariables = true;
}
