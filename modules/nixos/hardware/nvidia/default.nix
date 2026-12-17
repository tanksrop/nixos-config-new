{ config, lib, inputs, ... }:

let
  cfg = config.my.hardware.nvidia;
in
{
  imports = [ inputs.gpu-unlock.nixosModules.default ];

  options.my.hardware.nvidia.enable =
    lib.mkEnableOption "NVIDIA GPU support";

  config = lib.mkIf cfg.enable {
    services.xserver.videoDrivers = [ "nvidia" ];

    hardware.nvidia = {
      modesetting.enable = true;
      open = false;
    };

    hardware.gpu-unlock = {
      enable = true;
      families = [ "ada" ]; # turing, ampere, ada, ga100 (default: all)
      # targets = [ "0000:01:00.0" ]; # PCI addresses from `lspci -D` (default: "all")
      # resume = false;               # skip re-unlocking after suspend
      # loadIn = "initrd";            # see below
    };
  };
}
