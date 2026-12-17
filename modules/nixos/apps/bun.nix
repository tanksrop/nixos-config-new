{ config, lib, pkgs, ... }:

let
  cfg = config.my.apps.bun;
in
{
  options.my.apps.bun.enable = lib.mkEnableOption "bun";

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [ pkgs.bun ];
  };
}
