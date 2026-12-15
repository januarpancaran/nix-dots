{ ... }:
{
  wayland.windowManager.niri.settings = {
    layout = {
      gaps = 8;
      center-focused-column = "never";

      preset-column-widths._children = [
        { proportion = 0.33333; }
        { proportion = 0.5; }
        { proportion = 0.66667; }
      ];

      preset-window-heights = { };

      default-column-width.proportion = 1.0;

      focus-ring = {
        off = { };
        active-color = "#e6a6c8";
        inactive-color = "#10111b";
        urgent-color ="#f08a9b";
      };

      border = {
        on = { };
        width = 3;
        active-color = "#e6a6c8";
        inactive-color = "#10111b";
        urgent-color = "#f08a9b";
      };

      tab-indicator = {
        active-color = "#e6a6c8";
        inactive-color = "#503d4e";
        urgent-color = "#f08a9b";
      };

      insert-hint = {
        color = "#e6a6c880";
      };
    };

    recent-windows = {
      highlight = {
          active-color = "#e6a6c8";
          urgent-color = "#f08a9b";
      };
    };
  };
}
