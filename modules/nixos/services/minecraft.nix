{ config, lib, ... }:

let
  cfg = config.my.services.minecraft;
in
{
  options.my.services.minecraft = {
    enable = lib.mkEnableOption "Minecraft server firewall ports";

    tcpPorts = lib.mkOption {
      type = lib.types.listOf lib.types.port;
      default = [ 25565 ];
      description = "TCP ports to open for Minecraft (Java edition default: 25565).";
    };

    udpPorts = lib.mkOption {
      type = lib.types.listOf lib.types.port;
      default = [ ];
      example = [ 19132 ];
      description = "UDP ports to open for Minecraft (Bedrock edition commonly uses 19132).";
    };
  };

  config = lib.mkIf cfg.enable {
    networking.firewall.allowedTCPPorts = cfg.tcpPorts;
    networking.firewall.allowedUDPPorts = cfg.udpPorts;
  };
}
