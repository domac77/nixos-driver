{
  flake.homeModules.waybar =
    {
      lib,
      pkgs,
      ...
    }:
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
              format = "   {:%I:%M}";
              format-alt = "    {:%m/%d/%Y}";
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
                ""
                ""
              ];
              on-click-right = "pavucontrol";
            };

            "hyprland/workspaces" = {
              format = "{icon}";
              format-icons = {
                "1" = "󰑴";
                "2" = "";
                "3" = "";
                "4" = "󰙽";
                "5" = "󰍩";
                "6" = "";
                "7" = " ";
                "8" = "󰐕";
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

        style = lib.fileContents ./waybar/style.css;
      };
    };
}
