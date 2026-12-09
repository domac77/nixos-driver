{ inputs, ... }:
{
  flake.nixosModules.recomp-launcher = { pkgs, ... }: {
    environment.systemPackages = [
      inputs.recomp-launcher.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];
  };
}
