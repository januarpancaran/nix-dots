{ config, ... }:
{
  programs.umbriel.settings = {
    include.optional.files = [
      "${config.xdg.configHome}/umbriel/noctalia.toml"
    ];

    appearance = {
      blur.radius = 3;
      border_width = 3;
      corner_radius = 12;
    };

    layout = {
      gap = 8;
      extent_presets = [
        0.33333
        0.5
        0.66667
      ];

      scrolling = {
        center_focused = "never";
        default_extent_fraction = 1.0;
      };
    };
  };
}
