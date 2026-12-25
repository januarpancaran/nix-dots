{ userSettings, ... }:
{
  programs.noctalia.settings = {
    theme = {
      mode = "dark";
      source = "community";
      community_palette = "Mizuki-Akiyama";
      templates = {
        enable_builtin_templates = true;
        enable_community_templates = true;
        builtin_ids = [
          "ghostty"
          "gtk3"
          "gtk4"
          "kcolorscheme"
          "luciole"
          "niri"
          "qt"
          "umbriel"
        ];
        community_ids = [
          "bat"
          "fzf"
          "yazi"
          "zed"
        ];
      };
    };

    audio = {
      enable_overdrive = true;
    };

    idle = {
      behavior = {
        lock = {
          action = "lock";
          enabled = true;
          timeout = 600;
        };

        "screen-off" = {
          action = "screen_off";
          enabled = true;
          timeout = 660;
        };

        "lock-and-suspend" = {
          action = "lock_and_suspend";
          enabled = true;
          timeout = 900;
        };
      };

      behavior_order = [
        "lock"
        "screen-off"
        "lock-and-suspend"
      ];
      pre_action_fade_seconds = 2.0;
    };

    shell = {
      font_family = "Sans Serif";
      corner_radius_scale = 1.0;
      button_borders = true;
      card_borders = true;
      popup_borders = true;
      popup_shadows = true;
      telemetry_enabled = false;
      clipboard_enabled = false;
      launch_apps_as_systemd_services = false;
      polkit_agent = true;
      panel = {
        launcher_placement = "attached";
        polkit_placement = "attached";
        polkit_position = "center";
      };
      screenshot = {
        save_to_file = true;
        directory = "/home/${userSettings.username}/Pictures/Screenshots";
        filename_pattern = "Screenshot_%Y%m%d_%H%M%S";
        format = "png";
        append_mode_suffix = false;
        copy_to_clipboard = true;
        freeze_screen = true;
        remember_last_region = true;
      };
    };

    bar = {
      default = {
        position = "top";
        thickness = 36;
        background_opacity = 0.93;
        margin_ends = 0;
        margin_edge = 0;
        reserve_space = true;
        radius = 0;
        padding = 12;
        widget_spacing = 8;
        capsule = true;
        capsule_fill = "surface_container";
        capsule_foreground = "on_surface";
        color = "on_surface";
        icon_color = "primary";
        capsule_border = "outline_variant";
        capsule_opacity = 0.86;
        show_on_workspace_switch = true;
        start = [
          "launcher"
          "workspaces"
          "active-window"
        ];
        center = [ "clock" ];
        end = [
          "tray"
          "elijaharch/wl-screen-mirror:mirror"
          "volume"
          "brightness"
          "bluetooth"
          "network"
          "battery"
          "control-center"
        ];
      };
    };

    widget = {
      clock = {
        color = "primary";
        format = "{:%H:%M}";
        tooltip_format = "{:%A, %B %d, %Y}";
        font_weight = 600;
        capsule = true;
      };

      launcher = {
        glyph = "rocket";
      };

      workspaces = {
        style = "minimal";
        show_labels = true;
        label_source = "id";
        max_label_chars = 1;
      };

      "active-window" = {
        color = "primary";
        type = "active_window";
        min_length = 80;
        max_length = 220;
        display = "icon_and_text";
        title_scroll = "on_hover";
        capsule = false;
      };

      media = {
        max_length = 180;
        hide_when_no_media = true;
        title_scroll = "on_hover";
      };

      tray = {
        drawer = true;
        hide_passive = false;
        drawer_columns = 3;
      };

      volume = {
        color = "primary";
        show_label = true;
      };

      brightness = {
        show_label = false;
      };

      network = {
        show_label = false;
      };

      bluetooth = {
        show_label = false;
        hide_when_no_connected_device = false;
      };

      "control-center" = {
        glyph = "home";
      };

    };

    osd = {
      position = "bottom_center";
    };

    wallpaper = {
      enabled = true;
      directory = "/home/${userSettings.username}/Pictures/Wallpapers";
      fill_mode = "crop";
      transition_duration = 1500;
    };
  };
}
