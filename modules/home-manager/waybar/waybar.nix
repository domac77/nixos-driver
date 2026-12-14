{
  flake.homeModules.waybar =
    { pkgs, ... }:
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

        style = ''
          * {
              border: none;
              border-radius: 0px;
              margin: 0px;
              padding: 0px;
              /* color: #ebdbb2; */
              /* color: #282828; */
          }

          /* #workspaces button { */
          /*   box-shadow: none; */
          /*   text-shadow: none; */
          /*   padding: 0px; */
          /*   border-radius: 13px; */
          /*   border-color: #A020FF; */
          /*   margin-top: 3px; */
          /*   margin-bottom: 3px; */
          /**/
          /*   color: #f1f1f1; */
          /*   animation: gradient_f 20s ease-in infinite; */
          /*   transition: all 0.5s cubic-bezier(0.55, -0.68, 0.48, 1.682); */
          /* } */
          /**/
          /* #workspaces button.active { */
          /*   background: #4F2799; */
          /*   color: #ffffff; */
          /*   border-radius: 13px; */
          /*   border-color: #A020FF; */
          /*   border-radius: 18px 18px 18px 18px; */
          /*   animation: gradient_f 20s ease-in infinite; */
          /*   transition: all 0.3s cubic-bezier(0.55, -0.68, 0.48, 1.682); */
          /* } */
          /**/
          /* #workspaces button:hover { */
          /*   background: #d0ddd6; */
          /*   color: #313244; */
          /*   animation: gradient_f 20s ease-in infinite; */
          /*   transition: all 0.5s cubic-bezier(0.55, -0.68, 0.48, 1.682); */
          /* } */

          window#waybar {
              /* background-color: rgba(0,0,0,0); */
              font-family: JetBrainsMonoNerdFont;
              font-size: 11.5px;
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

          #workspaces button.active label {
              font-size: 14.5px;
          }
        '';
      };
    };
}
