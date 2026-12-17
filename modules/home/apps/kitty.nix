{ config, osConfig, lib, pkgs, ... }:

let
  enabled = osConfig.my.apps.kitty.enable;
in
{
  config = lib.mkIf enabled {
    programs.kitty = {
      enable = true;

      settings = {
        font_family = "JetBrains Mono";
        font_size = 12;

        background = "#1e1e2e";
        foreground = "#cdd6f4";

        cursor_shape = "block";
        scrollback_lines = 10000;
        background_opacity = 0.85;
        dynamic_background_opacity = true;

        enable_audio_bell = false;
        hide_window_decorations = true;
      };

      extraConfig = ''
        shell ${pkgs.fish}/bin/fish
      '';
    };
  };
}
