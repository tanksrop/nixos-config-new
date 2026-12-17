{ config, pkgs, ... }:

{
  # Add useful system tools for enhanced desktop experience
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
    
    # Additional utilities
    niri
    hyprlock
    jq
    
    # Original packages from your config
    grim
    slurp
    wl-clipboard
    swayidle

    # Image processing for lock screen
    imagemagick

    # Brightness control
    brightnessctl

    nautilus
    pulseaudio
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
    
    # For better font rendering - remove problematic fontconfig setting
    # FONTCONFIG_FILE = "${pkgs.lib.makeFontconfig true pkgs.roboto}";
  };
}
