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
          accessibility.ui_scale = 0.85;
          bar = {
            order = [ "main" ];
            main = {
              thickness = 25;
              label_source = "name";
              font_family = "JetBrainsMono Nerd Font";
              scale = 0.85;
              background_opacity = 0.7;
              compositor_blur = true;
              start = [
                "clock"
                "launcher"
                "active_window"
              ];
              center = [ "workspaces" ];
              end = [
                "media"
                "tray"
                "notifications"
                "clipboard"
                "network"
                "bluetooth"
                "volume"
                "control-center"
                "session"
              ];
            };
          };

          widget = {
            active_window.max_length = 520;
            clock.format = "{:%-I:%M %p}";
            workspaces = {
              style = "regular";
            };
          };
        };
      };
    };
  };
}
