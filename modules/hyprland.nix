{
  flake.nixosModules.hyprland = { pkgs, lib, ... }: {
    programs.hyprland = {
      enable = true;
      xwayland.enable = true;
    };

    xdg.portal = {
      enable = true;
      extraPortals = [
        pkgs.xdg-desktop-portal-gtk
      ];
    };

    home-manager.users.donny = {
      home.packages = with pkgs; [
        bluetuith
        grim
        imv
        pavucontrol
        nemo
        playerctl
        obsidian
        slurp
        wl-clipboard
      ];

      wayland.windowManager.hyprland = {
        enable = true;
        systemd.enable = false;
        settings =
          let
            inherit (lib.generators) mkLuaInline;
            workspaceNames = [
              "name:"
              "name:"
              "name:󰍩"
              "name:󰑴"
              "name:󰙽"
              "name:"
              "name:"
              "name:"
              "name:󰐕"
            ];
          in
          {
            mod._var = "SUPER";
            terminal._var = "alacritty";
            fileManager._var = "dolphin";
            # menu._var = "rofi -show drun";
            ipc._var = "noctalia msg";

            config = {
              general = {
                gaps_in = 3;
                gaps_out = 5;

                border_size = 2;

                resize_on_border = false;
                allow_tearing = false;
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
                };

                blur = {
                  enabled = true;
                  xray = true;
                  size = 3;
                  passes = 2;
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

              animations = {
                enabled = true;
              };

              master = {
                new_status = "master";
                mfact = 0.5;
              };

              scrolling = {
                fullscreen_on_one_column = true;
              };

              misc = {
                force_default_wallpaper = 0;
                disable_hyprland_logo = true;
                enable_swallow = true;
                swallow_regex = "^(Alacritty)$";
              };
            };

            monitor = [
              {
                output = "";
                mode = "preferred";
                position = "auto";
                scale = 1;
              }
            ];

            on = {
              _args = [
                "hyprland.start"
                (lib.generators.mkLuaInline ''
                  function()
                    hl.exec_cmd("noctalia")
                    hl.exec_cmd("[workspace  silent] obsidian")
                    -- hl.exec_cmd("[workspace 󰐕 silent] discord")
                    -- hl.dispatch(hl.dsp.focus({ workspace = "name:" }))
                  end
                '')
              ];
            };

            window_rule = {
              match.class = "dev.noctalia.Noctalia";
              float = true;
              size = "monitor_w*0.5625 monitor_h*0.85";
            };

            workspace_rule =
              (builtins.map (workspace: {
                inherit workspace;
                persistent = true;
                default = true;
              }) (lib.lists.reverseList workspaceNames))
              ++ [
                {
                  workspace = "special:scratchpad";
                  default = false;
                  layout = "floating";
                }
              ];

            layer_rule = [
              {
                name = "noctalia-no-anim";
                match.namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$";
                no_anim = true;
              }
              {
                name = "noctalia-blur";
                match.namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$";
                ignore_alpha = 0.5;
                blur = true;
                blur_popups = true;
              }
            ];

            bind = [
              {
                _args = [
                  (mkLuaInline "mod .. \" + RETURN\"")
                  (mkLuaInline "hl.dsp.exec_cmd(terminal)")
                ];
              }
              {
                _args = [
                  (mkLuaInline "mod .. \" + Q\"")
                  (mkLuaInline "hl.dsp.window.close()")
                ];
              }
              {
                _args = [
                  (mkLuaInline "mod .. \" + SHIFT + Q\"")
                  (mkLuaInline "hl.dsp.exec_cmd(\"command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'\")")
                ];
              }
              {
                _args = [
                  (mkLuaInline "mod .. \" + E\"")
                  (mkLuaInline "hl.dsp.exec_cmd(fileManager)")
                ];
              }
              {
                _args = [
                  (mkLuaInline "mod .. \" + SHIFT + SPACE\"")
                  (mkLuaInline "hl.dsp.window.float({ action = \"toggle\" })")
                ];
              }
              {
                _args = [
                  (mkLuaInline "mod .. \" + M\"")
                  (mkLuaInline "hl.dsp.window.fullscreen()")
                ];
              }
              {
                _args = [
                  (mkLuaInline "mod .. \" + SPACE\"")
                  (mkLuaInline "hl.dsp.exec_cmd(ipc .. \" panel-toggle launcher\")")
                ];
              }
              # {
              #   _args = [
              #     (mkLuaInline "mod .. \" + Super_L\"")
              #     (mkLuaInline "hl.dsp.exec_cmd(ipc .. \" panel-toggle launcher\")")
              #     (mkLuaInline "{ release = true }")
              #   ];
              # }
              {
                _args = [
                  (mkLuaInline "mod .. \" + comma\"")
                  (mkLuaInline "hl.dsp.exec_cmd(ipc .. \" panel-toggle launcher\")")
                ];
              }
              {
                _args = [
                  (mkLuaInline "\"ALT + Tab\"")
                  (mkLuaInline "hl.dsp.exec_cmd(ipc .. \" window-switcher hold\")")
                ];
              }
              {
                _args = [
                  (mkLuaInline "\"ALT + SHIFT + Tab\"")
                  (mkLuaInline "hl.dsp.exec_cmd(ipc .. \" window-switcher hold reverse\")")
                ];
              }
              {
                _args = [
                  (mkLuaInline "\"PRINT\"")
                  (mkLuaInline "hl.dsp.exec_cmd(\"noctalia msg screenshot-region\")")
                ];
              }
              {
                _args = [
                  (mkLuaInline "mod .. \" + H\"")
                  (mkLuaInline "hl.dsp.focus({ direction = \"left\" })")
                ];
              }
              {
                _args = [
                  (mkLuaInline "mod .. \" + L\"")
                  (mkLuaInline "hl.dsp.focus({ direction = \"right\" })")
                ];
              }
              {
                _args = [
                  (mkLuaInline "mod .. \" + K\"")
                  (mkLuaInline "hl.dsp.focus({ direction = \"up\" })")
                ];
              }
              {
                _args = [
                  (mkLuaInline "mod .. \" + J\"")
                  (mkLuaInline "hl.dsp.focus({ direction = \"down\" })")
                ];
              }
              {
                _args = [
                  (mkLuaInline "mod .. \" + SHIFT + H\"")
                  (mkLuaInline "hl.dsp.window.swap({ direction = \"left\" })")
                ];
              }
              {
                _args = [
                  (mkLuaInline "mod .. \" + SHIFT + L\"")
                  (mkLuaInline "hl.dsp.window.swap({ direction = \"right\" })")
                ];
              }
              {
                _args = [
                  (mkLuaInline "mod .. \" + SHIFT + J\"")
                  (mkLuaInline "hl.dsp.window.swap({ direction = \"down\" })")
                ];
              }
              {
                _args = [
                  (mkLuaInline "mod .. \" + SHIFT + K\"")
                  (mkLuaInline "hl.dsp.window.swap({ direction = \"up\" })")
                ];
              }
              {
                _args = [
                  (mkLuaInline "mod .. \" + R\"")
                  (mkLuaInline "hl.dsp.submap(\"resize\")")
                ];
              }
              {
                _args = [
                  (mkLuaInline "mod .. \" + grave\"")
                  (mkLuaInline "hl.dsp.workspace.toggle_special(\"magic\")")
                ];
              }
              {
                _args = [
                  (mkLuaInline "mod .. \" + SHIFT + grave\"")
                  (mkLuaInline "hl.dsp.window.move({ workspace = \"special:magic\" })")
                ];
              }
              {
                _args = [
                  (mkLuaInline "mod .. \" + mouse_down\"")
                  (mkLuaInline "hl.dsp.focus({ workspace = \"e+1\" })")
                ];
              }
              {
                _args = [
                  (mkLuaInline "mod .. \" + mouse_up\"")
                  (mkLuaInline "hl.dsp.focus({ workspace = \"e-1\" })")
                ];
              }
              {
                _args = [
                  (mkLuaInline "mod .. \" + mouse:272\"")
                  (mkLuaInline "hl.dsp.window.drag()")
                  { mouse = true; }
                ];
              }
              {
                _args = [
                  (mkLuaInline "mod .. \" + mouse:273\"")
                  (mkLuaInline "hl.dsp.window.resize()")
                  { mouse = true; }
                ];
              }
              {
                _args = [
                  "XF86AudioRaiseVolume"
                  (mkLuaInline "hl.dsp.exec_cmd(ipc .. \" volume-up 1\")")
                  {
                    locked = true;
                    repeating = true;
                  }
                ];
              }
              {
                _args = [
                  "XF86AudioLowerVolume"
                  (mkLuaInline "hl.dsp.exec_cmd(ipc .. \" volume-down 1\")")
                  {
                    locked = true;
                    repeating = true;
                  }
                ];
              }
              {
                _args = [
                  "XF86AudioMute"
                  (mkLuaInline "hl.dsp.exec_cmd(ipc .. \" volume-mute\")")
                  {
                    locked = true;
                    repeating = true;
                  }
                ];
              }
              # {
              #   _args = [
              #     "XF86AudioMicMute"
              #     (mkLuaInline "hl.dsp.exec_cmd(\"swayosd-client --input-volume mute-toggle\")")
              #     {
              #       locked = true;
              #       repeating = true;
              #     }
              #   ];
              # }
              # {
              #   _args = [
              #     "XF86AudioNext"
              #     (mkLuaInline "hl.dsp.exec_cmd(\"swayosd-client --playerctl next)\")")
              #     { locked = true; }
              #   ];
              # }
              # {
              #   _args = [
              #     "XF86AudioPause"
              #     (mkLuaInline "hl.dsp.exec_cmd(\"swayosd-client --playerctl play-pause)\")")
              #     { locked = true; }
              #   ];
              # }
              # {
              #   _args = [
              #     "XF86AudioPlay"
              #     (mkLuaInline "hl.dsp.exec_cmd(\"swayosd-client --playerctl play-pause)\")")
              #     { locked = true; }
              #   ];
              # }
              # {
              #   _args = [
              #     "XF86AudioPrev"
              #     (mkLuaInline "hl.dsp.exec_cmd(\"swayosd-client --playerctl prev)\")")
              #     { locked = true; }
              #   ];
              # }
              {
                _args = [
                  (mkLuaInline "mod .. \" + A\"")
                  (mkLuaInline "hl.dsp.submap(\"launch\")")
                ];
              }
              {
                _args = [
                  (mkLuaInline "mod .. \" + P\"")
                  (mkLuaInline "hl.dsp.exec_cmd(\"waybar-module-pomodoro toggle\")")
                ];
              }
              {
                _args = [
                  (mkLuaInline "mod .. \" + SHIFT + P\"")
                  (mkLuaInline "hl.dsp.exec_cmd(\"waybar-module-pomodoro reset\")")
                ];
              }
              # {
              #   _args = [
              #     (mkLuaInline "mod .. \" + CTRL + W\"")
              #     (mkLuaInline "hl.dsp.exec_cmd(\"killall waybar && waybar\")")
              #   ];
              # }
            ]
            ++ (builtins.concatLists (
              lib.imap1 (i: v: [
                {
                  _args = [
                    (mkLuaInline "mod .. \" + ${toString i}\"")
                    (mkLuaInline "hl.dsp.focus({ workspace = \"${v}\" })")
                  ];
                }
                {
                  _args = [
                    (mkLuaInline "mod .. \" + SHIFT + \" .. ${toString i}")
                    (mkLuaInline "hl.dsp.window.move({ workspace = \"${v}\", follow = false })")
                  ];
                }
              ]) workspaceNames
            ));

            define_submap = [
              {
                _args = [
                  "resize"
                  (mkLuaInline ''
                    function()
                      hl.bind("l", hl.dsp.window.resize({ x = 10, y = 0, relative = true }), { repeating = true })
                      hl.bind("h", hl.dsp.window.resize({ x = -10, y = 0, relative = true }), { repeating = true })
                      hl.bind("escape", hl.dsp.submap("reset"))
                    end
                  '')
                ];
              }
              {
                _args = [
                  "launch"
                  (mkLuaInline ''
                    function()
                      hl.bind("b", function()
                        hl.dispatch(hl.dsp.exec_cmd("qutebrowser"))
                        hl.dispatch(hl.dsp.submap("reset"))
                      end)

                      hl.bind("d", function()
                        hl.dispatch(hl.dsp.exec_cmd("discord"))
                        hl.dispatch(hl.dsp.submap("reset"))
                      end)

                      hl.bind("g", function()
                        hl.dispatch(hl.dsp.exec_cmd("[workspace ] steam"))
                        hl.dispatch(hl.dsp.submap("reset"))
                      end)

                      hl.bind("o", function()
                        hl.dispatch(hl.dsp.exec_cmd("[workspace ] obsidian"))
                        hl.dispatch(hl.dsp.submap("reset"))
                      end)

                      hl.bind("p", function()
                        hl.dispatch(hl.dsp.exec_cmd("firefox https://search.nixos.org/packages?channel=unstable"))
                        hl.dispatch(hl.dsp.submap("reset"))
                      end)

                      hl.bind("s", function()
                        hl.dispatch(hl.dsp.exec_cmd("firefox"))
                        hl.dispatch(hl.dsp.submap("reset"))
                      end)

                      hl.bind("v", function()
                        hl.dispatch(hl.dsp.exec_cmd("alacritty --command htop"))
                        hl.dispatch(hl.dsp.submap("reset"))
                      end)
                    end
                  '')
                ];
              }
            ];
          };
      };
    };
  };
}
