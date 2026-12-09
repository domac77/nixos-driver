{
  flake.homeModules.git = { pkgs, ... }: {
    programs.git = {
      enable = true;
      package = pkgs.gitFull;
      settings = {
        user.name = "domac77";
        user.email = "dony357@outlook.com";
      };
    };
  };
}
