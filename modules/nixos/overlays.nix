{ inputs, ... }: {
  flake.nixosModules.overlays = {
    nixpkgs.overlays = [
      inputs.nur.overlays.default
    ];
  };
}
