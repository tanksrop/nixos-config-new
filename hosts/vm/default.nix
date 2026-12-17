{ ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../../profiles/desktop
  ];

  networking.hostName = "vm";
  system.stateVersion = "26.11";

  boot.loader.grub.enable = true;
  boot.loader.grub.device = "/dev/vda";
}
