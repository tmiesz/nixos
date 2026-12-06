{ inputs, ... }:

{
  home-manager.users.wiqht = {
    imports = [
      inputs.noctalia.homeModules.default
    ];

    programs.noctalia = {
      enable = true;
      systemd.enable = true;

      settings = {
        theme = {
          mode = "dark";
          source = "builtin";
          builtin = "Catppuccin";
        };

        audio = {
          enable_sounds = false;
        };

        bar = {
          main = {
            enabled = true;

            monitor."main" = {
              match = "DP-4";
              enabled = false;
            };

            monitor."secondary" = {
              match = "DP-6";
              enabled = true;
              margin_ends = 15;
              start = [ "media" ];
              center = [ "clock" ];
              end = [
                "tray"
                "notifications"
                "clipboard"
                "volume"
                "control-center"
                "session"
              ];
            };
          };
        };

        shell.animation = {
          enabled = false;
        };

        shell.launcher = {
          layout = "simple";
          categories = false;
        };

        wallpaper = {
          enabled = true;

          fill_mode = "crop";
          fill_color = "#111111";

          transition_on_startup = false;
          directory = ./assets/wallpapers;
          per_monitor_directories = true;

          monitor = {
            "DP-4" = {
              enabled = true;
              directory = ./assets/wallpapers/main;
            };

            "DP-6" = {
              enabled = true;
              directory = ./assets/wallpapers/secondary;
            };
          };
        };

        backdrop = {
          enabled = true;
          blur_intensity = 0.5;
          tint_intensity = 0.3;
        };

        osd = {
          kinds = {
            media = false;
            lock_keys = false;
          };
        };

        lockscreen = {
          enabled = true;
        };

        idle = {
          behavior = {
            screen-off = {
              enabled = true;
              action = "screen_off";
              timeout = 600;
            };
            lock = {
              enabled = true;
              action = "lock";
              timeout = 1500;
            };
          };
        };

      };
    };
  };
}
