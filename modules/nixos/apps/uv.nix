{ config, lib, pkgs, ... }:

let
  cfg = config.my.apps.uv;
in
{
  options.my.apps.uv.enable = lib.mkEnableOption "uv";

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [ pkgs.uv ];
  };
}
