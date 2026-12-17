{ inputs, ... }:

{
  imports = [
    inputs.pelican-panel.nixosModules.pelican-panel
    inputs.pelican-panel.nixosModules.wings
  ];

  # Required because the module creates the user without declaring the group
  users.groups.pelican-panel = {};

  # Required by Wings to run game server containers
  virtualisation.docker.enable = true;

  # Pelican Web Panel
  services.pelican-panel = {
    enable = true;
    nginx.enable = true;
    port = 8000;
  };

   services.wings = {
     enable = true;
     node = {
       uuid = "e091f5f4-9137-41f7-bf2a-63ff463fbac4";
       tokenId = "XaPmvolnlqtc9pFp";
       tokenPath = "/var/lib/pelican-secrets/wings-token";
       remote = "http://192.168.0.105:8000";
       api = {
         port = 8081;
         };
     };
   };
}

