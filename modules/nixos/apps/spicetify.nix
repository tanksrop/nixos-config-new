{ config, lib, pkgs, inputs, ... }:

let
  cfg = config.my.apps.spicetify;
  spicetifyPkgs = inputs.spicetify-nix.legacyPackages.${pkgs.stdenv.hostPlatform.system};
in
{
  imports = [ inputs.spicetify-nix.nixosModules.spicetify ];

  options.my.apps.spicetify.enable = lib.mkEnableOption "Spicetify";

  config = lib.mkIf cfg.enable {
    programs.spicetify = {
      enable = true;

      enabledExtensions = with spicetifyPkgs.extensions; [
        hidePodcasts
        shuffle
      ];

      theme = spicetifyPkgs.themes.hazy;
    };
  };
}
