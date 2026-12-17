{ config, lib, ... }:

let
  cfg = config.my.features.gaming;
in
{
  options.my.features.gaming.enable =
    lib.mkEnableOption "gaming bundle";

  config = lib.mkIf cfg.enable {
    my.apps.gamescope.enable = lib.mkDefault true;
    my.apps.prismlauncher.enable = lib.mkDefault true;
    my.apps.heroic.enable = lib.mkDefault true;
    my.apps.steam.enable = lib.mkDefault true;
    my.apps.sunshine.enable = lib.mkDefault true;
  };
}
