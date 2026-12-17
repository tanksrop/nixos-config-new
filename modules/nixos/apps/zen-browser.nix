{ config, lib, pkgs, inputs, ... }:

let
  cfg = config.my.apps.zen-browser;
in
{
  options.my.apps.zen-browser.enable = lib.mkEnableOption "Zen Browser";

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [
      inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];
  };
}
