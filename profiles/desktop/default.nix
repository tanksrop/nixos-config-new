{ lib, ... }:

{
  # Feature bundles (all overridable from a host with plain assignments)
  my.features.cli-essentials.enable = lib.mkDefault true;
  my.features.gui-essentials.enable = lib.mkDefault true;
  my.features.communication.enable = lib.mkDefault true;
  my.features.niri.enable = lib.mkDefault true;
  my.features.gaming.enable = lib.mkDefault true;
  my.features.dev.enable = lib.mkDefault true;
  my.features.fonts.enable = lib.mkDefault true;
  my.features.pelican.enable = lib.mkDefault true;

  # Minecraft server firewall (TCP 25565; add UDP 19132 for Bedrock if needed)
  my.services.minecraft.enable = lib.mkDefault true;

  # Default terminal for niri/fuzzel
  my.desktop.terminal = lib.mkDefault "kitty";
}
