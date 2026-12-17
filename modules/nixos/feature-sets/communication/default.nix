{ config, lib, ... }:

let
  cfg = config.my.features.communication;
in
{
  options.my.features.communication.enable =
    lib.mkEnableOption "communication apps";

  config = lib.mkIf cfg.enable {
    my.apps.vesktop.enable = lib.mkDefault true;
  };
}
