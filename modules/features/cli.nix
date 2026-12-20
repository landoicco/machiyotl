# CLI basics missing from a default NixOS.
{
  config,
  lib,
  pkgs,
  ...
}:

{
  options.machiyotl.cli.enable = lib.mkEnableOption "CLI basics";

  config = lib.mkIf config.machiyotl.cli.enable {
    environment.systemPackages = with pkgs; [
      zip
      unzip
      htop
      tree
      jq
      file
    ];
  };
}
