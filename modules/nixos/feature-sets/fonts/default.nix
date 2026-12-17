{ config, lib, pkgs, ... }:

let
  cfg = config.my.features.fonts;
in
{
  options.my.features.fonts.enable =
    lib.mkEnableOption "additional fonts";

  config = lib.mkIf cfg.enable {
    fonts.packages = with pkgs; [
      nerd-fonts.jetbrains-mono
      nerd-fonts.symbols-only
    ];
  };
}
