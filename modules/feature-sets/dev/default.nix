{ config, pkgs, ... }:

{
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

  # Enable Ollama service for local LLMs
  services.ollama = {
    enable = true;
    host = "0.0.0.0";
    package = pkgs.ollama-cuda;
    environmentVariables = {
      OLLAMA_CONTEXT_LENGTH = "65536";
    };
  };
  
  # Add development tools to system packages
  environment.systemPackages = with pkgs; [
    (llama-cpp.override { cudaSupport = true; })
    vscode.fhs
    opencode
    uv
  ];
  networking.firewall = {
    enable = true;
    allowedTCPPorts = [ 11434];
  };
}

