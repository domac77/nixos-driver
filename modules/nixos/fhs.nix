{
  flake.nixosModules.fhs = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      # Slightly modified from https://discourse.nixos.org/t/tips-tricks-for-nixos-desktop/28488/2#p-100869-use-nixos-unstable-1
      (
        let
          base = appimageTools.defaultFhsEnvArgs;
        in
        buildFHSUserEnv (
          base
          // {
            name = "fhs";
            targetPkgs = pkgs: (base.targetPkgs pkgs) ++ [ pkgs.pkg-config ];
            profile = "export FHS=1";
            runScript = "zsh";
            extraOutputsToInstall = [ "dev" ];
          }
        )
      )
    ];
  };
}
