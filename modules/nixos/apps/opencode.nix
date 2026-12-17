{ config, lib, pkgs, ... }:

let
  cfg = config.my.apps.opencode;
in
{
  options.my.apps.opencode.enable = lib.mkEnableOption "opencode";

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [ pkgs.opencode ];
  };
}
