{ inputs, ... }: {
  flake.nixosModules.umbriel = { config, ... }: {
    imports = [ inputs.umbriel.nixosModules.default ];

    programs.umbriel.enable = true;

    home-manager.users.donny = {
      imports = [ inputs.umbriel.homeModules.default ];
      programs.umbriel = {
        enable = true;

        settings = {
          layout = {
            mode = "master";
            scrolling.default_extent_fraction = 0.5;
            gap = 5;
            master = {
              default_width_fraction = 0.5;
              new_becomes_master = true;
            };
          };

          general = {
            autostart = [ "noctalia" ];
            show_cheatsheet = false;
          };

          output.DP-2.workspaces = [
            ""
            ""
            "󰍩"
            "󰑴"
            "󰙽"
            ""
            ""
            ""
            "󰐕"
          ];

          window_rule = [
            {
              blur = true;
            }
            {
              match.app_id = "^dev.noctalia.Noctalia$";
              default_floating = true;
              default_floating_size_px = {
                width = 1020;
                height = 900;
              };
            }
            {
              match.app_id = "^dev.noctalia.UmbrielSharePicker$";
              default_floating = true;
              default_floating_size_px = {
                width = 800;
                height = 600;
              };
            }
            {
              match.app_id = "^dev.noctalia.UmbrielShortcuts$";
              default_floating = true;
              default_floating_size_px = {
                width = 940;
                height = 640;
              };
            }
            {
              match.title = "^(Picture-in-Picture|Picture in picture)$";
              default_floating = true;
              default_maximize = false;
              default_position = {
                x = 20;
                y = 20;
                anchor = "bottom_right";
              };
              # Uncomment both to keep focus on your current window when Picture-in-Picture opens or requests activation.
              # default_focused = false
              # focus_on_activate = false
            }
            {
              match.title = "^notificationtoasts_.+_desktop";
              default_position = {
                x = 0;
                y = 0;
                anchor = "bottom_right";
              };
              default_focused = false;
              default_pinned = true;
            }
            {
              match.title = "^REAPER";
              default_maximize = true;
            }
          ];

          layer_rule = [
            {
              match.namespace = "^noctalia-(bar-[^\"]+|notification|dock|panel|attached-panel|osd|desktop-widget-[^\"]*)$";
              blur = true;
              blur_ignore_alpha = 0.4;
              blur_popups = true;
            }
            {
              match.namespace = "^noctalia-(notification|dock|panel|attached-panel|osd)$";
              blur_optimized = false;
            }
          ];

          hot_corners.top_left = {
            enabled = true;
            delay_ms = 500;
            action = "overview-open";
          };

          colors =
            let
              inherit (config.lib.stylix) colors;
            in
            {
              background = "#${colors.base00}FF";
              text_primary = "#${colors.base05}FF";
              text_muted = "#${colors.base04}FF";
              accent_primary = "#${colors.base0D}FF";
              accent_secondary = "#${colors.base0A}FF";
              warning = "#${colors.base09}FF";
              error = "#${colors.base08}FF";
              insert_hint = "#${colors.base0C}80";
              backdrop = "#${colors.base00}FF";
              shadow = "#${colors.base00}7F";
            };

          input = {
            keyboard = {
              repeat_rate = 110;
              repeat_delay = 210;
            };

            focus.follows_mouse = "sloppy";
            cursor =
              let
                inherit (config.stylix) cursor;
              in
              {
                inherit (cursor) size;
                theme = cursor.name;
                warp_on_open = true;
              };
          };
          keybinds = {
            "Mod+Return" = {
              action = "spawn alacritty";
              repeat = false;
            };

            "Mod+Q" = {
              action = "window-close";
              repeat = false;
            };

            "Mod+Shift+Escape" = {
              action = "shortcuts-inhibit-toggle";
              allow_when_inhibited = true;
              repeat = false;
            };

            "Mod+Shift+Q" = "session-quit";

            "Mod+Space" = "spawn noctalia msg panel-toggle launcher";

            "Mod+H" = "window-focus-left";
            "Mod+J" = "window-focus-down";
            "Mod+K" = "window-focus-up";
            "Mod+L" = "window-focus-right";

            "Mod+Shift+H" = "window-swap-left";
            "Mod+Shift+J" = "window-swap-down";
            "Mod+Shift+K" = "window-swap-up";
            "Mod+Shift+L" = "window-swap-right";

            "Mod+Ctrl+H" = "column-focus-first";
            "Mod+Ctrl+L" = "column-focus-last";

            "Mod+Shift+Space" = {
              action = "window-toggle-floating";
              repeat = false;
            };

            "Mod+Shift+F" = {
              action = "window-focus-switch-floating";
              repeat = false;
            };

            "Mod+P" = {
              action = "window-toggle-pinned";
              repeat = false;
            };

            "Mod+M" = {
              action = "window-toggle-maximize-to-edges";
              repeat = false;
            };

            "Mod+F" = {
              action = "window-toggle-fullscreen";
              repeat = false;
            };

            "Mod+Ctrl+F" = {
              action = "window-toggle-maximize";
            };

            "Mod+Alt+F" = {
              action = "window-toggle-windowed-fullscreen";
              repeat = false;
            };

            "Mod+R" = "window-cycle-primary-extent";
            "Mod+Shift+R" = "window-cycle-primary-extent-back";
            "Mod+Minus" = "window-modify-primary-extent -0.02";
            "Mod+Equal" = "window-modify-primary-extent +0.02";
            "Mod+Ctrl+Minus" = "window-modify-secondary-extent -0.02";
            "Mod+Ctrl+Equal" = "window-modify-secondary-extent +0.02";
            "Mod+Comma" = "window-consume-left";
            "Mod+Period" = "window-consume-right";
            "Mod+Ctrl+Comma" = "window-consume-from-left";
            "Mod+Ctrl+Period" = "window-consume-from-right";
            "Mod+Shift+Comma" = "window-consume-or-expel-left";
            "Mod+Shift+Period" = "window-consume-or-expel-right";

            "Mod+W" = {
              action = "column-toggle-tabbed";
              repeat = false;
            };

            "Mod+Alt+Right" = "column-focus-tab-next";
            "Mod+Alt+Left" = "column-focus-tab-previous";
            "Mod+WheelUp" = "window-focus-left";
            "Mod+WheelDown" = "window-focus-right";
            "Mod+Ctrl+WheelUp" = "zoom-in";
            "Mod+Ctrl+WheelDown" = "zoom-out";

            "Mod+O" = {
              action = "overview-toggle";
              repeat = false;
            };

            "Alt+Tab" = "window-switcher-hold";
            "Alt+Shift+Tab" = "window-switcher-hold reverse";

            "Mod+1" = "workspace-switch --index 1";
            "Mod+2" = "workspace-switch --index 2";
            "Mod+3" = "workspace-switch --index 3";
            "Mod+4" = "workspace-switch --index 4";
            "Mod+5" = "workspace-switch --index 5";
            "Mod+6" = "workspace-switch --index 6";
            "Mod+7" = "workspace-switch --index 7";
            "Mod+8" = "workspace-switch --index 8";
            "Mod+9" = "workspace-switch --index 9";
            "Mod+Shift+1" = "window-move-to-workspace --index 1";
            "Mod+Shift+2" = "window-move-to-workspace --index 2";
            "Mod+Shift+3" = "window-move-to-workspace --index 3";
            "Mod+Shift+4" = "window-move-to-workspace --index 4";
            "Mod+Shift+5" = "window-move-to-workspace --index 5";
            "Mod+Shift+6" = "window-move-to-workspace --index 6";
            "Mod+Shift+7" = "window-move-to-workspace --index 7";
            "Mod+Shift+8" = "window-move-to-workspace --index 8";
            "Mod+Shift+9" = "window-move-to-workspace --index 9";

            "Mod+Shift+Grave" = {
              action = "window-move-to-scratchpad";
              repeat = false;
            };

            "Mod+Grave" = "scratchpad-toggle";

            "Mod+Ctrl+Grave" = {
              action = "window-restore-from-scratchpad";
              repeat = false;
            };

            "Mod+Tab" = "scratchpad-focus-next";

            "Mod+A" = {
              action = "submap launch";
              repeat = false;
            };

            "submap[launch],B" = {
              action = "spawn qutebrowser";
              submap = "reset";
            };

            "submap[launch],D" = {
              action = "spawn discord";
              submap = "reset";
            };

            "submap[launch],G" = {
              action = "spawn steam";
              submap = "reset";
            };

            "submap[launch],K" = {
              action = "spawn keepassxc";
              submap = "reset";
            };

            "submap[launch],O" = {
              action = "spawn obsidian";
              submap = "reset";
            };

            "submap[launch],P" = {
              action = "spawn firefox https://search.nixos.org/packages?channel=unstable";
              submap = "reset";
            };

            "submap[launch],R" = {
              action = "spawn reaper";
              submap = "reset";
            };

            "submap[launch],S" = {
              action = "spawn firefox";
              submap = "reset";
            };

            "submap[launch],V" = {
              action = "spawn alacritty -e htop";
              submap = "reset";
            };

            "XF86AudioRaiseVolume" = {
              action = "spawn noctalia msg volume-up 1";
              allow_when_locked = true;
            };

            "XF86AudioLowerVolume" = {
              action = "spawn noctalia msg volume-down 1";
              allow_when_locked = true;
            };

            "XF86AudioMute" = {
              action = "spawn noctalia msg volume-mute";
              allow_when_locked = true;
              repeat = false;
            };

            "XF86AudioPlay" = {
              action = "spawn noctalia msg media toggle";
              allow_when_locked = true;
              repeat = false;
            };

            "XF86AudioNext" = {
              action = "spawn noctalia msg media next";
              allow_when_locked = true;
            };

            "XF86AudioPrev" = {
              action = "spawn noctalia msg media previous";
              allow_when_locked = true;
            };

            "XF86MonBrightnessUp" = {
              action = "spawn noctalia msg brightness-up";
              allow_when_locked = true;
            };

            "XF86MonBrightnessDown" = {
              action = "spawn noctalia msg brightness-down";
              allow_when_locked = true;
            };

            "Mod+Alt+C" = {
              action = "cheatsheet-toggle";
              repeat = false;
            };
          };
        };
      };
    };
  };
}
