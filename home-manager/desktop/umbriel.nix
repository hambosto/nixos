{
  config,
  lib,
  pkgs,
  ...
}:
{
  programs.umbriel = {
    enable = true;
    settings = {
      animation = {
        border = {
          curve = "easeout";
          duration_ms = 250;
          enabled = false;
        };
        curve = "easeout";
        dim_unfocused = {
          curve = "easeout";
          dim = 0;
          duration_ms = 250;
          enabled = false;
        };
        duration_ms = 250;
        enabled = true;
        layers = {
          curve = "easeout";
          duration_ms = 250;
          enabled = false;
        };
        overview = {
          curve = "easeout";
          duration_ms = 250;
          enabled = true;
        };
        scratchpad = {
          blur = false;
          curve = "easeout";
          dim = 0.5;
          duration_ms = 250;
          enabled = false;
        };
        windows_in = {
          curve = "easeout";
          duration_ms = 150;
          enabled = true;
          scale = 0.85;
          style = "popin";
        };
        windows_move = {
          curve = "snappy";
          duration_ms = 250;
          enabled = true;
        };
        windows_out = {
          curve = "easeout";
          duration_ms = 150;
          enabled = true;
          style = "fade";
        };
        workspaces = {
          curve = "easeout";
          duration_ms = 250;
          enabled = true;
        };
      };

      appearance = {
        blur = {
          brightness = 1.0;
          client_requests = true;
          contrast = 1.1;
          enabled = true;
          noise = 0.01;
          optimized = false;
          passes = 3;
          radius = 7;
          saturation = 1.5;
        };
        border_width = 2;
        corner_radius = 10;
        drag_opacity = 1;
        outer_border_width = 0;
        prefer_no_csd = true;
        shadow = {
          enabled = true;
          offset_x = 2;
          offset_y = 2;
          softness = 10;
        };
      };

      colors = with config.lib.stylix.colors.withHashtag; {
        accent_primary = base0D;
        accent_secondary = base0A;
        backdrop = "#000000";
        background = base00;
        border = {
          focused = base0D;
          outer = base01;
          unfocused = base02;
        };
        error = base08;
        insert_hint = "${base0D}80";
        overview = {
          background_tint = "${base00}30";
          badge = base0D;
          workspace_background = "${base00}44";
        };
        shadow = "#0000007F";
        tab_bar = {
          active = base0D;
          active_text = base00;
          active_unfocused = base02;
          active_unfocused_text = base05;
          background = base01;
          text = base04;
          urgent = base08;
          urgent_text = base00;
        };
        text_muted = base04;
        text_primary = base05;
        title_bar = {
          background = base02;
          background_unfocused = base01;
          close = base08;
          close_glyph = base00;
          close_glyph_hover = base00;
          maximize = base0D;
          maximize_glyph = base00;
          maximize_glyph_hover = base00;
          minimize = base0A;
          minimize_glyph = base00;
          minimize_glyph_hover = base00;
          text = base05;
          text_unfocused = base04;
        };
        warning = base0A;
      };

      effects = {
        preset = {
          # add preset here
        };
        # set preset here
      };

      environment = {
        CLUTTER_BACKEND = "wayland";
        ELECTRON_OZONE_PLATFORM_HINT = "wayland";
        GDK_BACKEND = "wayland,x11";
        GDK_SCALE = "1";
        MOZ_ENABLE_WAYLAND = "1";
        OZONE_PLATFORM = "wayland";
        QT_AUTO_SCREEN_SCALE_FACTOR = "1";
        QT_QPA_PLATFORM = "wayland";
        QT_QPA_PLATFORMTHEME = "qt6ct";
        QT_WAYLAND_DISABLE_WINDOWDECORATION = "1";
        SDL_VIDEODRIVER = "wayland";
      };

      general = {
        autostart = [ ];
        show_cheatsheet = false;
      };

      hot_corners = {
        top_left = {
          action = "overview-open";
          delay_ms = 1;
          enabled = true;
        };
        top_right = {
          action = "overview-close";
          delay_ms = 1;
          enabled = true;
        };
      };

      input = {
        cursor = {
          hardware_cursor = false;
          size = config.stylix.cursor.size;
          theme = config.stylix.cursor.name;
        };
        focus.follows_mouse = "always";
        keyboard = {
          layout = "us";
          repeat_delay = 600;
          repeat_rate = 25;
        };
        mouse.natural_scroll = false;
        touchpad = {
          natural_scroll = true;
          tap = true;
        };
      };

      keybinds = {
        "Mod+Space" = "spawn ${lib.getExe config.programs.noctalia.package} msg panel-toggle launcher";
        "Mod+Return" = "spawn ${lib.getExe pkgs.ghostty}";
        "Mod+Escape" = "spawn ${lib.getExe config.programs.noctalia.package} msg panel-toggle session";

        "Mod+A" = "spawn ${lib.getExe config.programs.noctalia.package} msg annotate";
        "Mod+E" = "spawn ${lib.getExe pkgs.ghostty} -e ${lib.getExe pkgs.yazi}";
        "Mod+B" = "spawn ${lib.getExe pkgs.ghostty} -e ${lib.getExe pkgs.btop}";

        "Mod+Q" = "window-close";
        "Mod+F" = "window-toggle-fullscreen";
        "Mod+M" = "window-toggle-maximize";
        "Mod+V" = "window-toggle-floating";
        "Mod+P" = "window-toggle-pinned";
        "Mod+O" = "overview-toggle";

        "Mod+Slash" = "cheatsheet-toggle";
        "Mod+Tab" = "window-focus-next";

        "Mod+Left" = "window-focus-left";
        "Mod+Right" = "window-focus-right";
        "Mod+Up" = "window-focus-up";
        "Mod+Down" = "window-focus-down";

        "Mod+Ctrl+Left" = "column-move-left";
        "Mod+Ctrl+Right" = "column-move-right";
        "Mod+Ctrl+Up" = "window-move-up";
        "Mod+Ctrl+Down" = "window-move-down";

        "Mod+Comma" = "window-consume-or-expel-left";
        "Mod+Period" = "window-consume-or-expel-right";

        "Mod+C" = "column-center";
        "Mod+Shift+C" = "window-center";

        "Mod+Shift+Left" = "window-modify-primary-extent -0.1";
        "Mod+Shift+Right" = "window-modify-primary-extent 0.1";
        "Mod+Shift+Up" = "window-modify-secondary-extent -0.1";
        "Mod+Shift+Down" = "window-modify-secondary-extent 0.1";

        "Mod+BracketLeft" = "window-cycle-primary-extent-back";
        "Mod+BracketRight" = "window-cycle-primary-extent";
        "Mod+Shift+BracketLeft" = "window-cycle-secondary-extent-back";
        "Mod+Shift+BracketRight" = "window-cycle-secondary-extent";

        "Mod+Ctrl+K" = "layout-scroll-up";
        "Mod+Ctrl+J" = "layout-scroll-down";

        "Mod+Alt+Left" = "output-focus-left";
        "Mod+Alt+Right" = "output-focus-right";
        "Mod+Alt+Up" = "output-focus-up";
        "Mod+Alt+Down" = "output-focus-down";

        "Mod+0" = "workspace-switch 10";
        "Mod+1" = "workspace-switch 1";
        "Mod+2" = "workspace-switch 2";
        "Mod+3" = "workspace-switch 3";
        "Mod+4" = "workspace-switch 4";
        "Mod+5" = "workspace-switch 5";
        "Mod+6" = "workspace-switch 6";
        "Mod+7" = "workspace-switch 7";
        "Mod+8" = "workspace-switch 8";
        "Mod+9" = "workspace-switch 9";

        "Mod+Shift+0" = "window-move-to-workspace 10";
        "Mod+Shift+1" = "window-move-to-workspace 1";
        "Mod+Shift+2" = "window-move-to-workspace 2";
        "Mod+Shift+3" = "window-move-to-workspace 3";
        "Mod+Shift+4" = "window-move-to-workspace 4";
        "Mod+Shift+5" = "window-move-to-workspace 5";
        "Mod+Shift+6" = "window-move-to-workspace 6";
        "Mod+Shift+7" = "window-move-to-workspace 7";
        "Mod+Shift+8" = "window-move-to-workspace 8";
        "Mod+Shift+9" = "window-move-to-workspace 9";

        "Mod+WheelUp" = "workspace-previous";
        "Mod+WheelDown" = "workspace-next";

        "Alt+Tab" = "spawn ${lib.getExe config.programs.noctalia.package} msg window-switcher hold";

        "Print" = "spawn ${lib.getExe config.programs.noctalia.package} msg screenshot-region";
        "Shift+Print" = "spawn ${lib.getExe config.programs.noctalia.package} msg screenshot-fullscreen";
        "Ctrl+Print" = "spawn ${lib.getExe config.programs.noctalia.package} msg screenshot-annotate";

        "Mod+S" = "window-toggle-scratchpad";
        "Mod+Shift+S" = "scratchpad-toggle";
        "Mod+Ctrl+S" = "window-restore-from-scratchpad";

        "XF86AudioLowerVolume" = "spawn ${lib.getExe config.programs.noctalia.package} msg volume-down";
        "XF86AudioMicMute" = "spawn ${lib.getExe config.programs.noctalia.package} msg mic-mute";
        "XF86AudioMute" = "spawn ${lib.getExe config.programs.noctalia.package} msg volume-mute";
        "XF86AudioRaiseVolume" = "spawn ${lib.getExe config.programs.noctalia.package} msg volume-up";
        "XF86MonBrightnessDown" =
          "spawn ${lib.getExe config.programs.noctalia.package} msg brightness-down";
        "XF86MonBrightnessUp" = "spawn ${lib.getExe config.programs.noctalia.package} msg brightness-up";
      };

      layer_rule = [
        {
          blur = true;
          blur_ignore_alpha = 0.5;
          blur_optimized = false;
          blur_popups = true;
          match.namespace = "^noctalia-(bar-[^\"]+|notification|dock|panel|attached-panel|osd|desktop-widget-[^\"]*)$";
        }
      ];

      layout = {
        extent_presets = [
          0.25
          0.5
          0.75
          1.0
        ];
        gap = 6;
        mode = "scrolling";

        scrolling = {
          center_underfull_strip = true;
          default_extent_fraction = 0.5;
        };

        struts = {
          bottom = 0;
          left = 0;
          right = 0;
          top = 0;
        };
      };

      output = {
        eDP-1 = {
          position = [
            0
            0
          ];
          scale = 1;
          transform = "normal";
        };
      };

      overview = {
        background_blur = true;
        workspace_wallpaper = false;
      };

      window_rule = [
        {
          blur = true;
          blur_optimized = false;
        }
        {
          default_floating = true;
          default_maximize = false;
          default_position = {
            anchor = "bottom_right";
            x = 20;
            y = 20;
          };
          match.title = "^(Picture-in-Picture|Picture in picture)$";
        }
        {
          default_floating = true;
          default_floating_size_px = {
            height = 900;
            width = 1020;
          };
          match.app_id = "^dev.noctalia.Noctalia$";
        }
        {
          block_capture = true;
          default_floating = true;
          default_floating_size_px = {
            height = 600;
            width = 800;
          };
          match.app_id = "^dev.noctalia.UmbrielSharePicker$";
        }
        {
          block_capture = true;
          blur = false;
          match.app_id = "^meetingly$";
          opacity = 0.80;
        }
      ];

      workspaces = {
        back_and_forth = true;
        empty_above = false;
      };
    };
  };
}
