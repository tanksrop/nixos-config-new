{ config, lib, pkgs, ... }:

let
  cfg = config.my.apps.steam;
in
{
  options.my.apps.steam.enable = lib.mkEnableOption "Steam";

  config = lib.mkIf cfg.enable {
    programs.steam = {
      enable = true;
      extraCompatPackages = [ pkgs.proton-ge-bin ];
    };
  };
}
