{ config, lib, pkgs, ... }:

let
  cfg = config.my.apps.heroic;
in
{
  options.my.apps.heroic.enable = lib.mkEnableOption "Heroic Games Launcher";

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [ pkgs.heroic ];
  };
}
