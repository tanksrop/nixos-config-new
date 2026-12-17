{ config, lib, pkgs, ... }:

let
  cfg = config.my.apps.llama-cpp;
in
{
  options.my.apps.llama-cpp.enable = lib.mkEnableOption "local llama.cpp with CUDA";

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [
      (pkgs.llama-cpp.override { cudaSupport = true; })
    ];

    networking.firewall.allowedTCPPorts = [ 11434 ];
  };
}
