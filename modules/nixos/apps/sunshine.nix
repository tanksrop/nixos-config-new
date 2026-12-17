{ config, lib, ... }:

let
  cfg = config.my.apps.sunshine;
in
{
  options.my.apps.sunshine.enable = lib.mkEnableOption "Sunshine game streaming host";

  config = lib.mkIf cfg.enable {
    services.sunshine = {
      enable = true;
      autoStart = true;
      capSysAdmin = true;
      openFirewall = true;
    };
  };
}
