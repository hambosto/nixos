{ config, lib, ... }:
{
  programs.noctalia = {
    enable = true;
    systemd.enable = true;
    customPalettes.stylix = {
      base = "Stylix";
      dark = with config.lib.stylix.colors.withHashtag; {
        error = base08;
        hover = base02;
        on_error = base00;
        on_hover = base05;
        on_primary = base00;
        on_secondary = base00;
        on_surface = base05;
        on_surface_variant = base04;
        on_tertiary = base00;
        outline_variant = base03;
        primary = base0D;
        secondary = base0E;
        surface = base00;
        surface_container = base01;
        terminal = {
          background = base00;
          bright = {
            black = base03;
            blue = base0D;
            cyan = base0C;
            green = base0B;
            magenta = base0E;
            red = base08;
            white = base07;
            yellow = base0A;
          };
          cursor = base05;
          cursor_text = base00;
          foreground = base05;
          normal = {
            black = base00;
            blue = base0D;
            cyan = base0C;
            green = base0B;
            magenta = base0E;
            red = base08;
            white = base05;
            yellow = base0A;
          };
          selection_bg = base02;
          selection_fg = base05;
        };
        tertiary = base0C;
      };
      version = 2;
    };
    settings = {
      audio.enable_sounds = true;
      bar.default = {
        background_opacity = config.stylix.opacity.desktop;
        capsule = false;
        capsule_group = [ ];
        capsule_opacity = config.stylix.opacity.desktop;
        capsule_radius = 10;
        center = [ "clock" ];
        end = [
          "tray"
          "network"
          "volume"
          "brightness"
          "battery"
          "control-center"
          "notifications"
          "session"
        ];
        font_weight = 700;
        margin_edge = 5;
        margin_ends = 325;
        margin_opposite_edge = 5;
        radius = 10;
        start = [
          "launcher"
          "workspaces"
          "active_window"
        ];
        thickness = 35;
        widget_spacing = 10;
      };
      battery.warning_threshold = 30;
      desktop_widgets.enabled = false;
      dock.background_opacity = config.stylix.opacity.desktop;
      idle = {
        behavior = {
          lock = {
            action = "lock";
            enabled = true;
            timeout = 600;
          };
          lock-and-suspend = {
            action = "lock_and_suspend";
            enabled = true;
            timeout = 900;
          };
          screen-off = {
            action = "screen_off";
            enabled = true;
            timeout = 660;
          };
        };
        behavior_order = [
          "screen-off"
          "lock-and-suspend"
          "lock"
        ];
      };
      location.address = "Malang, Indonesia";
      lockscreen = {
        fingerprint = false;
        wallpaper = config.stylix.image;
      };
      lockscreen_widgets = {
        enabled = true;
        grid = {
          cell_size = 16;
          major_interval = 4;
          visible = true;
        };
        schema_version = 2;
        widget = {
          "lockscreen-login-box@eDP-1" = {
            box_height = 196;
            box_width = 810;
            cx = 960;
            cy = 1077;
            output = "eDP-1";
            rotation = 0;
            settings = {
              background_opacity = config.stylix.opacity.desktop;
              background_radius = 12;
              center_password_text = false;
              input_opacity = 1;
              input_radius = 6;
              layout = "regular";
              show_caps_lock = true;
              show_keyboard_layout = true;
              show_login_button = true;
              show_media = true;
              show_session_buttons = true;
              show_unlock_hint = true;
              show_weather = true;
            };
            type = "login_box";
          };
          lockscreen-widget-0000000000000001 = {
            box_height = 192;
            box_width = 400;
            cx = 960;
            cy = 232;
            output = "eDP-1";
            rotation = 0;
            settings = {
              background = false;
              clock_style = "digital";
            };
            type = "clock";
          };
        };
        widget_order = [
          "lockscreen-login-box@eDP-1"
          "lockscreen-widget-0000000000000001"
        ];
      };
      notification.background_opacity = config.stylix.opacity.popups;
      osd = {
        background_opacity = config.stylix.opacity.popups;
        orientation = "vertical";
        position = "center_right";
        position_vertical = "center_right";
      };
      plugins.source = [
        {
          enabled = false;
          kind = "git";
          location = "https://github.com/noctalia-dev/official-plugins";
          name = "official";
        }
        {
          enabled = false;
          kind = "git";
          location = "https://github.com/noctalia-dev/community-plugins";
          name = "community";
        }
      ];
      shell = {
        avatar_path = ../../assets/profile-picture.jpg;
        clipboard_enabled = false;
        clipboard_keep_from_closed_apps = false;
        font_family = config.stylix.fonts.sansSerif.name;
        lang = "en";
        launch_apps_as_systemd_services = true;
        launcher = {
          auto_paste = "off";
          category_icons_only = true;
          fetch_exchange_rates = false;
          layout = "simple";
          providers.calculator.global = false;
          show_app_origin_indicator = false;
          sort_by_usage = false;
          track_usage = false;
        };
        panel = {
          control_center_placement = "attached";
          control_center_position = "center";
          launcher_placement = "floating";
          polkit_placement = "floating";
          session_placement = "attached";
          transparency_mode = "glass";
        };
        polkit_agent = true;
        screenshot = {
          copy_to_clipboard = false;
          freeze_screen = false;
          save_to_file = true;
        };
        session.show_shortcuts = false;
        settings_show_advanced = true;
        settings_window_translucent = true;
        shadow.alpha = 0.7;
      };
      theme = {
        custom_palette = "stylix";
        mode = "dark";
        source = "custom";
      };
      wallpaper = {
        default = {
          path = config.stylix.image;
        };
        enabled = true;
        fill_color = "on_primary";
        transition = [
          "crt"
          "melt"
          "pixel"
        ];
        transition_on_startup = true;
      };
      widget = {
        battery = {
          display_mode = "graphic";
        };
        clock.format = "{:%H:%M %p}";
        control-center.glyph = "menu-2";
        launcher.glyph = "grid-dots";
        network.show_label = true;
        workspaces = {
          hide_when_empty = true;
          show_labels = false;
        };
      };
    };
  };

  home.activation.cleanup = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    for path in \
      "${config.home.homeDirectory}/.local/share/qalculate" \
      "${config.home.homeDirectory}/.local/state/noctalia" \
      "${config.home.homeDirectory}/.cache/noctalia"; do
      if [ -e "$path" ]; then
        rm -rf "$path"
      fi
    done
  '';
}
