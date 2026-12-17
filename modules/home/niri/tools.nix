{ config, osConfig, lib, pkgs, ... }:

let
  enabled = osConfig.my.features.niri.enable;
in
{
  config = lib.mkIf enabled {
    # Add useful system tools for the niri desktop session
    home.packages = with pkgs; [
      # Screenshot and screen recording tools
      maim
      slop
      xclip

      # System monitoring
      htop

      # Image viewing
      feh

      # Media tools
      playerctl

      # Utilities
      hyprlock
      jq

      # Wayland tools
      grim
      slurp
      wl-clipboard
      swayidle

      # Image processing for lock screen
      imagemagick

      # Brightness control
      brightnessctl

      # Desktop apps / notifications
      mako
      nautilus
      pavucontrol
      awww
      xwayland-satellite
    ];

    services.swayidle = {
      enable = true;
      events = {
        before-sleep = "sh -c 'exec ~/.config/niri/lock.sh'";
      };
      timeouts = [
        {
          timeout = 300; # 5 minutes
          command = "sh -c 'exec ~/.config/niri/lock.sh'";
        }
        {
          timeout = 600; # 10 minutes
          command = "sh -c 'exec ~/.config/niri/lock.sh'";
        }
      ];
    };

    # Set up environment variables for better visual experience
    home.sessionVariables = {
      # Enable fractional scaling in wayland applications
      GDK_SCALE = "1";
      GDK_DPI_SCALE = "1";
    };
  };
}
