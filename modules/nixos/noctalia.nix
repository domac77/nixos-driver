{ inputs, ... }: {
  flake.nixosModules.noctalia = { ... }: {
    imports = [
      inputs.noctalia.nixosModules.default
    ];

    programs.noctalia = {
      enable = true;
      recommendedServices.enable = true;
    };

    home-manager.users.donny = {
      imports = [
        inputs.noctalia.homeModules.default
      ];

      programs.noctalia = {
        enable = true;
        settings = {
          bar = {
            order = [ "main" ];
            main = {
              thickness = 25;
              font_family = "JetBrainsMono Nerd Font";
              font_scale = 0.85;
            };
          };

          widget = {
            clock.format = "{:%-I:%M %p}";
            workspaces = {
              style = "focus_hint";
            };
          };
        };
      };
    };
  };
}
