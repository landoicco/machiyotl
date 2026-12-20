# This VM's NixOS configuration, built on machiyotl. install.sh sets the
# desktop, the hostname and the machiyotl URL.
{
  description = "NixOS configuration for this VM";

  inputs.machiyotl.url = "github:landoicco/machiyotl";

  outputs =
    { machiyotl, ... }:
    let
      desktop = "kde";
      hostname = "machiyotl";
    in
    {
      # Named after the hostname, so a plain `nixos-rebuild switch` finds it
      nixosConfigurations.${hostname} = machiyotl.inputs.nixpkgs.lib.nixosSystem {
        modules = [
          machiyotl.nixosModules.development
          machiyotl.nixosModules.${desktop}
          ./hardware-configuration.nix
          ./configuration.nix
          { networking.hostName = hostname; }
        ];
      };
    };
}
