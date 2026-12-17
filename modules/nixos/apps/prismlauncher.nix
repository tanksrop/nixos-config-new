{ config, lib, pkgs, ... }:

let
  cfg = config.my.apps.prismlauncher;
in
{
  options.my.apps.prismlauncher.enable = lib.mkEnableOption "Prism Launcher";

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [ pkgs.prismlauncher ];
  };
}
