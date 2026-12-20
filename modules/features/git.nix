# git with the user's public identity.
{ config, lib, ... }:

{
  options.machiyotl.git.enable = lib.mkEnableOption "git";

  config = lib.mkIf config.machiyotl.git.enable {
    # System-wide, so root's commits in /etc/nixos carry it too
    programs.git = {
      enable = true;
      config.user = {
        name = "Lando Icaza";
        email = "landoicco@gmail.com";
      };
    };
  };
}
