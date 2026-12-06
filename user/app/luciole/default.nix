{
  programs.luciole = {
    enable = true;
    settings = {
      browser = {
        always_show_status_bar = true;
        chooser_directories_first = true;
        chooser_hidden_last = false;
        chooser_show_hidden = true;
        chooser_show_preview = true;
        chooser_short_by = "name";
        chooser_short_descending = false;
        density = "comfortable";
        reduce_animations = true;
        remember_folder_views = true;
        show_hidden = true;
        show_permanent_deletion = true;
        view_mode = "list";
      };

      colors = {
        primary = "#ebbcba";
        on_primary = "#191724";
        primary_container = "#584851";
        on_primary_container = "#ebbcba";
        secondary = "#9ccfd8";
        on_secondary = "#191724";
        secondary_container = "#404e5a";
        on_secondary_container = "#9ccfd8";
        tertiary = "#31748f";
        on_tertiary = "#e0def4";
        tertiary_container = "#203244";
        on_tertiary_container = "#5ea0bc";
        error = "#eb6f92";
        on_error = "#191724";
        error_container = "#583145";
        on_error_container = "#fd7fa2";
        surface = "#191724";
        on_surface = "#e0def4";
        on_surface_variant = "#908caa";
        surface_container_low = "#1f1d2f";
        surface_container = "#26233a";
        surface_container_high = "#2e2b47";
        surface_container_highest = "#373253";
        outline_variant = "#403d52";
        shadow = "#191724";
        scrim = "#000000";
        hover = "#524f67";
        on_hover = "#e0def4";
      };
    };
  };
}
