{ config, lib, ... }:

let
  cfg = config.my.features.niri;
in
{
  options.my.features.niri.enable =
    lib.mkEnableOption "niri Wayland desktop";

  config = lib.mkIf cfg.enable {
    programs.niri.enable = true;
    programs.xwayland.enable = true;

    environment.etc."niri/config.kdl".text =
      lib.replaceStrings
        [ "@TERMINAL@" "@MAKO@" ]
        [
          config.my.desktop.terminal
          (lib.optionalString config.my.apps.mako.enable ''spawn-at-startup "mako"'')
        ]
        (builtins.readFile ./config.kdl);

    services.displayManager.sddm = {
      enable = true;
      wayland.enable = true;
    };

    services.pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
      jack.enable = true;
    };

    security.rtkit.enable = true;
    xdg.portal.enable = true;

    # Default desktop apps for the niri session
    my.apps.kitty.enable = lib.mkDefault true;
    my.apps.fuzzel.enable = lib.mkDefault true;
    my.apps.waybar.enable = lib.mkDefault true;
    my.apps.mako.enable = lib.mkDefault true;
  };
}
