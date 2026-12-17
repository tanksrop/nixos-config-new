{ config, lib, ... }:

let
  cfg = config.my.features.plasma;
in
{
  options.my.features.plasma.enable =
    lib.mkEnableOption "KDE Plasma 6 desktop";

  config = lib.mkIf cfg.enable {
    services.desktopManager.plasma6.enable = true;
    services.displayManager.sddm.enable = true;
    xdg.portal.enable = true;
  };
}
