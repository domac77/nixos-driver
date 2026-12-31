{ inputs, ... }: {
  flake.nixosModules.catppuccin = { pkgs, config, ... }: {
    imports = [
      inputs.stylix.nixosModules.stylix
      inputs.silentSDDM.nixosModules.default
    ];

    stylix = {
      enable = true;
      #TODO: Remove this at some time...
      enableReleaseChecks = false;
      base16Scheme = "${pkgs.base16-schemes}/share/themes/catppuccin-mocha.yaml";
      polarity = "dark";

      image = builtins.fetchurl {
        url = "https://raw.githubusercontent.com/zhichaoh/catppuccin-wallpapers/refs/heads/main/mandelbrot/mandelbrot_gap_maroon.png";
        sha256 = "0909r6hjz5ld6hb07sq9cjkpm9qzzssl19yp7vn6r6fhk0bgxv2x";
      };

      cursor = {
        name = "catppuccin-mocha-dark-cursors";
        package = pkgs.catppuccin-cursors.mochaDark;
        size = 21;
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
      theme = "catppuccin-mocha";
      settings = {
        "LockScreen.Clock" = {
          format = "h:mm AP";
        };
      };
    };

    home-manager.users.donny = {
      stylix = {
        enable = true;
        targets = {
          gtksourceview.enable = false;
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
        settings = {
          theme = {
            mode = "dark";
            source = "builtin";
            builtin = "Catppuccin";
          };

          wallpaper = {
            enabled = true;
            default.path = "${config.stylix.image}";
          };
        };
      };

      programs.lazyvim = {
        plugins.colorscheme = ''
          return {
            { "catppuccin/nvim",
              name = "catppuccin",
            },
            {
              "LazyVim/LazyVim",
              opts = {
                colorscheme = "catppuccin-mocha",
              }
            }
          }
        '';
      };
    };
  };
}
