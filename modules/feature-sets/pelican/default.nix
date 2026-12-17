{ inputs, ... }:

{
  imports = [
    inputs.pelican-panel.nixosModules.pelican-panel
    inputs.pelican-panel.nixosModules.wings
  ];

  # Required by Wings to run game server containers
  virtualisation.docker.enable = true;

  # Pelican Web Panel
  services.pelican-panel = {
    enable = true;
    nginx.enable = true;
  };

  # Pelican Wings Daemon (uncomment after creating a Node in the web installer)
  # services.wings = {
  #   enable = true;
  #   node = {
  #     uuid = "<node-uuid>";
  #     tokenId = "<node-token-id>";
  #     tokenPath = "/var/lib/pelican-secrets/wings-token";
  #     remote = "http://localhost";
  #   };
  # };
}

