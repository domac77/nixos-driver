{
  flake.nixosModules.keyd = {
    systemd.services.keyd.restartIfChanged = false;
    services.keyd.keyboards.default = {
      ids = [ "*" ];
      settings.main = {
        capslock = "esc";
        esc = "capslock";
      };
    };
  };
}
