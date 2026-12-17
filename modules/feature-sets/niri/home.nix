{ pkgs, ... }:

{
  home.stateVersion = "24.05";

  imports = [
    ./apps/kitty.nix
    ./apps/waybar.nix
    ./apps/fuzzel.nix
    ./tools.nix
  ];

  xdg.configFile = {
    "niri/lock.sh".source = ./lock.sh;
    "niri/lock.sh".executable = true;
    "hypr/hyprlock.conf".source = ./hyprlock.conf;
    "niri/music.sh".source = ./music.sh;
    "niri/music.sh".executable = true;
    "niri/fetch_art.sh".source = ./fetch_art.sh;
    "niri/fetch_art.sh".executable = true;
  };
}
