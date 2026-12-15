{
  flake.homeModules.swayosd =
    { pkgs, config, ... }:
    {
      # services.swayosd = {
      #   enable = true;
      #   stylePath = config.xdg.configFile."swayosd/style.css".source;
      # };

      home.packages = [ pkgs.swayosd ];

      xdg.configFile = {
        "swayosd/style.css".text =
          let
            inherit (config.lib.stylix) colors;
          in
          ''
            window#osd {
              border-radius: 10px;
              /* border: 2px solid @outline; */
              background: alpha(#${colors.base01}, 0.75);
              font-size: 11px;
            }

            window#osd #container {
              margin: 6px;
              padding: 2px;
              background: transparent;
            }

            window#osd image {
              -gtk-icon-transform: scale(0.7);
            }

            window#osd image,
            window#osd label {
              color: #${colors.base05};
            }

            window#osd progressbar:disabled,
            window#osd image:disabled {
              opacity: 0.5;
            }

            window#osd progressbar {
              min-height: 6px;
              border-radius: 999px;
              background: transparent;
              border: none;
            }

            window#osd trough {
              min-height: inherit;
              border-radius: inherit;
              border: none;
              background: alpha(#${colors.base00}, 0.5);
            }

            window#osd progress {
              min-height: inherit;
              border-radius: inherit;
              border: none;
              background: #${colors.base05};
            }
          '';

        "swayosd/config.toml".text = ''
          [server]
          show_percentage = true
          top_margin = 1.0
          playerctl_format = ""
        '';
      };
    };
}
