{ inputs, ... }: {
  flake.homeModules.lazyvim = { pkgs, ... }: {
    imports = [
      inputs.lazyvim.homeManagerModules.default
    ];

    programs.lazyvim = {
      enable = true;
      extras = {
        lang.nix.enable = true;
        lang.rust.enable = true;
      };
      extraPackages = with pkgs; [
        nil
        nixfmt
        statix
      ];
    };
  };
}
