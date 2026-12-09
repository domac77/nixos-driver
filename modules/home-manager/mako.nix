{
  flake.homeModules.mako = {
    services.mako = {
      enable = true;
      settings.default-timeout = 15000;
    };
  };
}
