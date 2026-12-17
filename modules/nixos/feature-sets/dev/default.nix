{ config, lib, ... }:

let
  cfg = config.my.features.dev;
in
{
  options.my.features.dev = {
    enable = lib.mkEnableOption "development tooling bundle";

    ai.enable = lib.mkOption {
      type = lib.types.bool;
      default = true;
      description = "Enable local AI tooling as part of the dev bundle.";
    };
  };

  config = lib.mkIf cfg.enable {
    my.apps.vscode.enable = lib.mkDefault true;
    my.apps.opencode.enable = lib.mkDefault true;
    my.apps.uv.enable = lib.mkDefault true;
    my.apps.bun.enable = lib.mkDefault true;
    my.apps.llama-cpp.enable = lib.mkDefault cfg.ai.enable;

    nix.settings = {
      substituters = [
        "https://cache.nixos-cuda.org"
        "https://cache.flox.dev"
      ];
      trusted-public-keys = [
        "cache.nixos-cuda.org:74DUi4Ye579gUqzH4ziL9IyiJBlDpMRn9MBN8oNan9M="
        "flox-cache-public-1:7F4OyH7ZCnFhcze3fJdfyXYLQw/aV7GEed86nQ7IsOs="
      ];
    };
  };
}
