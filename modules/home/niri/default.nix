{ config, osConfig, lib, ... }:

let
  enabled = osConfig.my.features.niri.enable;
in
{
  config = lib.mkIf enabled {
    xdg.configFile = {
      "niri/lock.sh" = {
        source = ./lock.sh;
        executable = true;
      };
      "niri/music.sh" = {
        source = ./music.sh;
        executable = true;
      };
      "niri/fetch_art.sh" = {
        source = ./fetch_art.sh;
        executable = true;
      };
      "hypr/hyprlock.conf".source = ./hyprlock.conf;
    };
  };
}
