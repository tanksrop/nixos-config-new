{ config, lib, pkgs, ... }:

let
  cfg = config.my.features.cli-essentials;
in
{
  options.my.features.cli-essentials.enable =
    lib.mkEnableOption "essential CLI tools";

  config = lib.mkIf cfg.enable {
    environment.systemPackages = with pkgs; [
      git
      curl
      wget
      neovim
      fastfetch
      sl
      vim
      jq
    ];
  };
}
