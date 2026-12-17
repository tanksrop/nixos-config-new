{ config, lib, ... }:

let
  cfg = config.my.features.gui-essentials;
in
{
  options.my.features.gui-essentials.enable =
    lib.mkEnableOption "essential GUI apps";

  config = lib.mkIf cfg.enable {
    my.apps.zen-browser.enable = lib.mkDefault true;
    my.apps.spicetify.enable = lib.mkDefault true;
  };
}
