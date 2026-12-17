{ config, pkgs, inputs, ... }:

{
  imports = [ inputs.gpu-unlock.nixosModules.default ];
  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.nvidia = {
    modesetting.enable = true;
    open = false;
  };

  # Ensure allowUnfree is set here as well for nvidia packages
  nixpkgs.config.allowUnfree = true;
  hardware.gpu-unlock = {
    enable = true;
    families = [ "ada" ];          # turing, ampere, ada, ga100 (default: all)
    # targets = [ "0000:01:00.0" ];   # PCI addresses from `lspci -D` (default: "all")
    # resume = false;                 # skip re-unlocking after suspend
    # loadIn = "initrd";              # see below
};
}
