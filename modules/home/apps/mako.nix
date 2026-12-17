{ config, osConfig, lib, ... }:

let
  enabled = osConfig.my.apps.mako.enable;
in
{
  config = lib.mkIf enabled {
    services.mako = {
      enable = true;
      settings = {
        font = "JetBrainsMono Nerd Font 12";
        background-color = "#1e1e2eee";
        text-color = "#cdd6f4";
        border-color = "#89b4fa";
        border-size = 1;
        border-radius = 12;
        default-timeout = 5000;
        anchor = "top-right";
        layer = "top";
        margin = 10;
        padding = "12";
        width = 350;
        height = 150;
        icons = true;
        markup = true;
      };
    };
  };
}
