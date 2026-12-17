{ inputs, ... }:
{
  flake.nixosModules.disko = {
    imports = [
      inputs.disko.nixosModules.default
      ../../disko/desktop-ephemeral.nix
    ];
  };
}
