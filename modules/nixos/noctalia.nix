{ inputs, ... }: {
  flake.nixosModules.noctalia = { pkgs, ... }: {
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

      home.packages = [ pkgs.udiskie ];

      programs.noctalia = {
        enable = true;
        settings = {
          accessibility.ui_scale = 0.85;

          plugins = {
            enabled = [ "aristides/udiskie" ];
            source = [
              {
                name = "community";
                kind = "path";
                location = "${inputs.noctalia-community-plugins}";
                enabled = true;
              }
            ];
          };

          plugin_settings."aristides/udiskie".file_manager_cmd = "luciole";

          widget = {
            active_window.max_length = 520;
            audio_visualizer = {
              centered = false;
              width = 112;
            };
            clock.format = "{:%-I:%M %p}";
            network.show_label = false;
            udiskie = {
              type = "aristides/udiskie:status";
              show_glyph = true;
            };
            workspaces = {
              style = "regular";
            };
          };

          bar = {
            order = [ "main" ];
            main = {
              thickness = 25;
              label_source = "name";
              concave_edge_corners = false;
              margin_edge = 7;
              margin_ends = 8;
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
                "audio_visualizer"
                "volume"
                "tray"
                "notifications"
                "clipboard"
                "udiskie"
                "network"
                "bluetooth"
                "control-center"
                "session"
              ];
            };
          };
        };
      };
    };
  };
}
