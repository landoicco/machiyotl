# Desktop apps; extensions and settings are unmanaged.
{
  config,
  lib,
  pkgs,
  ...
}:

{
  options.machiyotl.guiApps.enable = lib.mkEnableOption "VS Code and Brave";

  config = lib.mkIf config.machiyotl.guiApps.enable {
    environment.systemPackages = with pkgs; [
      vscode
      brave
    ];
  };
}
