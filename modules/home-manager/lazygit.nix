{
  flake.homeModules.lazygit = {
    programs.lazygit = {
      enable = true;
      settings = {
        disableStartupPopups = true;
      };
    };
  };
}
