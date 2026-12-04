{
  # Noctalia v5 (`pkgs.noctalia`, driven by home-manager's own
  # `programs.noctalia` module) replaced the v4 Quickshell shell: the option is
  # `programs.noctalia`, the config is TOML at ~/.config/noctalia/config.toml,
  # bars list widgets by *name*, and each widget's options live in its own
  # `widget.<name>` table. Settings are validated with `noctalia config
  # validate` at build time.
  programs.noctalia = {
    enable = true;
    settings = {
      # 外部モニターの明るさを DDC/CI で制御する。noctalia は PATH 上の `ddcutil`
      # を呼ぶので、home.packages に ddcutil を入れておく（niri.nix）。
      # 両モニターとも backlight を持たない外部モニターなので backend を ddcutil に固定する。
      brightness = {
        enable_ddcutil = true;
        # 昼夜で明るさを自動切り替え（明るさの値はモニターごとに指定）
        enable_scheduled_brightness = true;
        monitor = {
          # PX248WAVE
          "HDMI-A-2" = {
            backend = "ddcutil";
            scheduled_day_brightness = 0.8;
            scheduled_night_brightness = 0.0;
          };
          # PX27U Wave
          "DP-2" = {
            backend = "ddcutil";
            scheduled_day_brightness = 0.8;
            scheduled_night_brightness = 0.0;
          };
        };
      };

      bar.default = {
        position = "top";
        capsule = false;
        start = [
          "control-center"
          "network"
          "bluetooth"
          "cpu"
          "ram"
          "disk"
          "media"
        ];
        center = [ "workspaces" ];
        end = [
          "battery"
          "clock"
        ];
      };

      widget = {
        # v4's single SystemMonitor widget is three sysmon instances in v5.
        cpu = {
          type = "sysmon";
          stat = "cpu_usage";
        };
        ram = {
          type = "sysmon";
          stat = "ram_used";
        };
        disk = {
          type = "sysmon";
          stat = "disk_used_pct";
        };
        media = {
          type = "media";
          max_length = 500.0;
        };
        workspaces = {
          type = "workspaces";
          hide_when_empty = false;
          show_labels = false;
        };
        battery = {
          type = "battery";
          display_mode = "graphic";
        };
        clock = {
          type = "clock";
          color = "primary";
          format = "{:%a %m/%d %H:%M:%S}";
          vertical_format = "{:%H:%M:%S}";
        };
      };

      theme = {
        mode = "dark";
        source = "builtin";
        # Builtins are Ayu, Catppuccin, Dracula, Eldritch, Gruvbox, Kanagawa,
        # Noctalia, Nord, Rosé Pine and Tokyo-Night. (v4's "Monochrome" scheme
        # no longer exists.)
        builtin = "Nord";
      };

      shell.avatar_path = "/home/nusk/.face";
      location.address = "Tokyo, Japan";
    };
  };

  home.file.".face".source = ../../images/face.png;
}
