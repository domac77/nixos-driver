{ inputs, ... }: {
  flake.nixosModules.gruvbox = { pkgs, config, ... }: {
    imports = [
      inputs.noctalia.nixosModules.default
      inputs.stylix.nixosModules.stylix
      inputs.silentSDDM.nixosModules.default
    ];

    stylix = {
      enable = true;
      base16Scheme = "${pkgs.base16-schemes}/share/themes/gruvbox-dark-hard.yaml";
      polarity = "dark";

      # I think this breaks my system, so it's disabled
      targets.console.enable = false;

      image = builtins.fetchurl {
        url = "https://raw.githubusercontent.com/domac77/wallpaper-collection/refs/heads/main/forest-2.jpg";
        sha256 = "0lihk9kc1givn4fl3bhrjwizssplfpqnh826xha9jvzqg45c5b26";
      };

      cursor = {
        name = "Bibata-Modern-Classic";
        package = pkgs.bibata-cursors;
        size = 9;
      };

      fonts = {
        serif = {
          package = pkgs.noto-fonts;
          name = "Noto Serif";
        };

        sansSerif = {
          package = pkgs.noto-fonts;
          name = "Noto Sans";
        };

        monospace = {
          package = pkgs.nerd-fonts.jetbrains-mono;
          name = "JetBrainsMono Nerd Font";
        };

        emoji = {
          package = pkgs.noto-fonts-color-emoji;
          name = "Noto Color Emoji";
        };

        sizes = {
          applications = 11;
          terminal = 9;
          desktop = 11.5;
          popups = 10;
        };
      };
    };

    programs.silentSDDM = {
      enable = true;
      theme = "gruvbox";
      settings = {
        "LockScreen.Clock" = {
          format = "h:mm AP";
        };
      };
    };

    programs.noctalia = {
      enable = true;
      recommendedServices.enable = true;
    };

    home-manager.users.donny = {
      imports = [
        inputs.noctalia.homeModules.default
      ];

      stylix = {
        enable = true;
        targets = {
          firefox = {
            profileNames = [ "donny" ];
            colorTheme.enable = true;
          };

          waybar = {
            colors.enable = false;
            fonts.enable = false;
          };

          noctalia = {
            colors.enable = false;
          };
        };
      };

      programs.noctalia = {
        enable = true;
        settings = {
          theme = {
            mode = "dark";
            source = "builtin";
            builtin = "Gruvbox";
          };

          wallpaper = {
            enabled = true;
            default.path = "${config.stylix.image}";
          };

          bar = {
            order = [ "main" ];
            main = {
              thickness = 25;
              font_family = "JetBrainsMono Nerd Font";
              font_scale = 0.85;
            };
          };

          widget = {
            clock.format = "{:%I:%M} %p";
            workspaces = {
              style = "focus_hint";
            };
          };
        };
      };

      programs.lazyvim = {
        plugins.colorscheme = ''
          return {
            { "ellisonleao/gruvbox.nvim", opts = {
              contrast = "hard",
            } },
            {
              "LazyVim/LazyVim",
              opts = {
                colorscheme = "gruvbox",
              },
            },
          }
        '';
      };
    };
  };
}
