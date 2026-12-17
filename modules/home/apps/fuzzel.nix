{ config, osConfig, lib, ... }:

let
  enabled = osConfig.my.apps.fuzzel.enable;
in
{
  config = lib.mkIf enabled {
    programs.fuzzel = {
      enable = true;
      settings = {
        main = {
          font = "JetBrains Mono 12";
          lines = 10;
          terminal = osConfig.my.desktop.terminal;
          width = 45;
          height = 480;
          anchor = "center";
          margin = 20;
          placeholder = "Type to search...";
        };

        colors = {
          background = "1e1e2ecc";
          text = "cdd6f4ff";
          selection = "89b4fa33";
          selection-text = "1e1e2eff";
          match = "89b4faff";
          border = "89b4fa66";
        };

        border = {
          width = 1;
          radius = 16;
        };
      };
    };
  };
}
