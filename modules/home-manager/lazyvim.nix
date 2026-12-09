{ inputs, ... }: {
  flake.homeModules.lazyvim = {
    imports = [
      inputs.lazyvim.homeManagerModules.default
    ];

    programs.lazyvim = {
      enable = true;
      extras = {
        lang.nix.enable = true;
        lang.rust.enable = true;
      };
    };
  };
}
