{
  flake.homeModules.hyprland = { pkgs, ... }: {
    home.packages = with pkgs; [
      bluetuith
      grim
      imv
      pavucontrol
      kdePackages.dolphin
      playerctl
      slurp
      wl-clipboard
    ];

    wayland.windowManager.hyprland = {
      enable = true;
      systemd.enable = false;
      configType = "hyprlang";
      settings = {
        monitor = [
          ",preferred,auto,1"
        ];

        "$terminal" = "alacritty";
        "$fileManager" = "dolphin";
        "$menu" = "rofi --show drun";
        "$mainMod" = "SUPER";

        exec-once = [
          "waybar"
          # "swaybg -i ~/Pitctures/wallpapers/forest-2"
          "swayosd-server"
          "vesktop -m"
          "[workspace 7 silent] obsidian"
        ];

        general = {
          gaps_in = 3;
          gaps_out = 5;
          border_size = 2;
          col = {
            active_border = {
              colors = [
                "rgba(d8a657ee)"
                "rgba(ea6962ee)"
              ];
              angle = 45;
            };
            inactive_border = "rgba(1d2021aa)";
          };
          resize_on_border = false;
          layout = "master";
        };

        decoration = {
          rounding = 3;
          rounding_power = 3;

          active_opacity = 1.0;
          inactive_opacity = 1.0;

          shadow = {
            enabled = true;
            range = 4;
            render_power = 3;
            color = "0xee1a1a1a";
          };

          blur = {
            enabled = true;
            size = 3;
            passes = 1;
            vibrancy = 0.1696;
          };
        };

        input = {
          kb_layout = "us";
          kb_variant = "";
          kb_model = "";
          kb_options = "";
          kb_rules = "";

          follow_mouse = 1;

          sensitivity = 0;

          touchpad = {
            natural_scroll = false;
          };

          repeat_delay = 210;
          repeat_rate = 110;
        };

        animations.enabled = true;

        bind = [
          "$mod, RETURN, exec, $terminal"
          "$mod, Q, killactive"
          "$mod SHIFT, Q, exec, command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch exit"
          "$mod, E, exec, $fileManager"
          "$mod SHIFT, SPACE, togglefloating"
          "$mod, M, fullscreen"
          "$mod, R, exec, $menu"

          "$mod, H, movefocus, l"
          "$mod, L, movefocus, r"
          "$mod, K, movefocus, u"
          "$mod, J, movefocus, d"

          "$mod SHIFT, H, swapwindow, l"
          "$mod SHIFT, L, swapwindow, r"
          "$mod SHIFT, K, swapwindow, u"
          "$mod SHIFT, J, swapwindow, d"

          "$mod CTRL, L, resizeactive, 100 0"
          "$mod CTRL, H, resizeactive, -100 0"
          "$mod CTRL, J, resizeactive, 0 100"
          "$mod CTRL, K, resizeactive, 0 -100"

          "$mod, grave, togglespecialworkspace, magic"
          "$mod SHIFT, grave, movetoworkspace, special:magic"

          "$mod, mouse_down, workspace, e+1"
          "$mod, mouse_up, workspace, e-1"

          ", XF86AudioRaiseVolume, exec, swayosd-client --output-volume 1"
          ", XF86AudioLowerVolume, exec, swayosd-client --output-volume -1"
          ", XF86AudioMute, exec, swayosd-client --output-volume mute-toggle"
          ", XF86AudioMicMute, exec, swayosd-client --input-volume mute-toggle"

          ", XF86AudioNext, exec, swayosd-client --playerctl next"
          ", XF86AudioPause, exec, swayosd-client --playerctl play-pause"
          ", XF86AudioPlay, exec, swayosd-client --playerctl play-pause"
          ", XF86AudioPrev, exec, swayosd-client --playerctl prev"

          "$mod, S, exec, firefox"
          # "$mod, C, exec, [workspace 5] ~/.local/bin/gemmaQ4chat.sh"
          # "$mod, C, exec, [workspace 5] firefox --new-window http://127.0.0.1:3000"
          "$mod, O, exec, [workspace 7] obsidian"
          "$mod, B, exec, [workspace 3] qutebrowser"
          "$mod, V, exec, alacritty --command htop"
          "$mod, P, exec, waybar-module-pomodoro toggle"
          "$mod SHIFT, P, exec, waybar-module-pomodoro reset"
          "$mod CTRL, W, exec, killall waybar && waybar"

          "$mod, 1, workspace, 1"
          "$mod SHIFT, 1, movetoworkspace, 1"
          "$mod, 2, workspace, 2"
          "$mod SHIFT, 2, movetoworkspace, 2"
          "$mod, 3, workspace, 3"
          "$mod SHIFT, 3, movetoworkspace, 3"
          "$mod, 4, workspace, 4"
          "$mod SHIFT, 4, movetoworkspace, 4"
          "$mod, 5, workspace, 5"
          "$mod SHIFT, 5, movetoworkspace, 5"
          "$mod, 6, workspace, 6"
          "$mod SHIFT, 6, movetoworkspace, 6"
          "$mod, 7, workspace, 7"
          "$mod SHIFT, 7, movetoworkspace, 7"
          "$mod, 8, workspace, 8"
          "$mod SHIFT, 8, movetoworkspace, 8"
          "$mod, 9, workspace, 9"
          "$mod SHIFT, 9, movetoworkspace, 9"
        ];

        binde = [
          "$mod CTRL, L, resizeactive, 100 0"
          "$mod CTRL, H, resizeactive, -100 0"
          "$mod CTRL, J, resizeactive, 0 100"
          "$mod CTRL, K, resizeactive, 0 -100"

          ", XF86AudioRaiseVolume, exec, swayosd-client --output-volume 1"
          ", XF86AudioLowerVolume, exec, swayosd-client --output-volume -1"
          ", XF86AudioMute, exec, swayosd-client --output-volume mute-toggle"
          ", XF86AudioMicMute, exec, swayosd-client --input-volume mute-toggle"
        ];

        bindl = [
          ", XF86AudioNext, exec, swayosd-client --playerctl next"
          ", XF86AudioPause, exec, swayosd-client --playerctl play-pause"
          ", XF86AudioPlay, exec, swayosd-client --playerctl play-pause"
          ", XF86AudioPrev, exec, swayosd-client --playerctl prev"
        ];

        bindm = [
          "$mod, mouse:272, movewindow"
          "$mod, mouse:273, resizewindow"
        ];
      };
    };
  };
}
