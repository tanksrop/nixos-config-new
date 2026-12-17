{ config, lib, pkgs, ... }:

let
  cfg = config.my.apps.vscode;
in
{
  options.my.apps.vscode.enable = lib.mkEnableOption "VS Code (FHS)";

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [ pkgs.vscode.fhs ];
  };
}
