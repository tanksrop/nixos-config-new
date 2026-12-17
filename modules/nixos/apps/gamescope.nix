{ config, lib, pkgs, ... }:

let
  cfg = config.my.apps.gamescope;
in
{
  options.my.apps.gamescope.enable = lib.mkEnableOption "gamescope";

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [ pkgs.gamescope ];
  };
}
