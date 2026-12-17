{ lib, ... }:

{
  options.my.desktop.terminal = lib.mkOption {
    type = lib.types.str;
    default = "kitty";
    example = "alacritty";
    description = "Terminal command used by the niri config and application launchers.";
  };

  options.my.apps.kitty.enable = lib.mkEnableOption "kitty terminal (Home Manager)";
  options.my.apps.fuzzel.enable = lib.mkEnableOption "fuzzel application launcher (Home Manager)";
  options.my.apps.waybar.enable = lib.mkEnableOption "waybar status bar (Home Manager)";
  options.my.apps.mako.enable = lib.mkEnableOption "mako notification daemon (Home Manager)";
}
