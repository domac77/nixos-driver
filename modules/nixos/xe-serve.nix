{ ... }:
{
  flake.nixosModules.xe-serve = { pkgs, ... }: {
    environment.systemPackages = [
      (pkgs.callPackage ../../pkgs/xe-serve.nix { })
    ];
  };
}
