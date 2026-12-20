# Cursor from nixpkgs-unstable (see the overlay in flake.nix); settings
# and extensions are unmanaged, like VS Code's.
{
  config,
  lib,
  pkgs,
  ...
}:

{
  options.machiyotl.cursor.enable = lib.mkEnableOption "Cursor";

  config = lib.mkIf config.machiyotl.cursor.enable {
    environment.systemPackages = [ pkgs.code-cursor ];
  };
}
