{ ... }:

{
  # Enable experimental Nix features
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # Enable the firewall explicitly; individual modules open their ports
  networking.firewall.enable = true;

  # Enable direnv
  programs.direnv.enable = true;

  # Enable PCSC daemon for smartcard support
  services.pcscd.enable = true;
}
