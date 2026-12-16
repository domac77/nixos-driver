{
  flake.homeModules.waybar =
    { pkgs, config, ... }:
    {
      home.packages = with pkgs; [
        pavucontrol
      ];

      programs.waybar = {
        enable = true;
        settings = [
          {
            layer = "top";
            position = "top";
            height = 23;

            modules-left = [ "hyprland/workspaces" ];
            modules-center = [ "hyprland/window" ];
            modules-right = [
              "custom/pomodoro"
              "tray"
              "network"
              "disk"
              "memory"
              "pulseaudio"
              "clock"
            ];

            clock = {
              format = " {:%I:%M}";
              format-alt = " {:%m/%d/%Y}";
            };

            disk = {
              format = "󰨣 {percentage_free}%";
              format-alt = "󰨣 {free} free";
              path = "/";
            };

            memory = {
              format = "󰍹 {}%";
              format-alt = "󰍹 {used}GiB";
              on-click-right = "alacritty -e htop";
            };

            network = {
              format = "{icon}";
              format-alt = "{essid} ({signalStrength}%) {icon}";
              format-icons = [
                "󰤯"
                "󰤟"
                "󰤢"
                "󰤢"
                "󰤨"
              ];
              on-click-right = "alacritty -e nmcli";
            };

            pulseaudio = {
              format = "{icon} {volume}%";
              format-alt = "{icon} {description}";
              format-bluetooth = "{icon}󰂯 {volume}%";
              format-muted = "󰝟";
              format-icons.default = [
                ""
                ""
              ];
              on-click-right = "pavucontrol";
            };

            "hyprland/workspaces" = {
              format = "{icon}";
              format-icons = {
                "1" = "";
                "2" = "";
                "3" = "󰍩";
                "4" = "󰑴";
                "5" = "󰙽";
                "6" = "";
                "7" = "";
                "8" = "";
                "9" = "󰐕";
              };
            };

            "custom/pomodoro" = {
              format = "{}";
              return-type = "json";
              exec = "waybar-module-pomodoro --autow --autob";
              on-click = "waybar-module-pomodoro toggle";
              on-click-right = "waybar-module-pomodoro reset";
            };

          }
        ];

        style =
          let
            inherit (config.lib.stylix) colors;
          in
          ''
            * {
              border: none;
              border-radius: 0px;
              margin: 0px;
              padding: 0px;
              color: #${colors.base05};
            }

            window#waybar {
              background-color: #${colors.base00};
            }

            #backlight,
            #clock,
            #disk,
            #memory,
            #pulseaudio,
            #tray,
            #tags,
            #custom-pomodoro,
            #window {
              margin-right: 8px;
              margin-left: 8px;
              padding: 3px;
            }

            #battery,
            #network {
              margin-right: 5px;
              margin-left: 5px;
              font-size: 14px;
            }

            #workspaces button label {
              color: #${colors.base05};
            }

            #workspaces button.active label {
              color: #${colors.base0A};
            }

            #workspaces button.empty label {
              color: #${colors.base01};
              font-size: ${toString (config.stylix.fonts.sizes.desktop + 1)};
            }
          '';
      };
    };
}
