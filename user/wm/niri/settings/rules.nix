{ ... }:
{
  wayland.windowManager.niri.settings = {
    _children = [
      {
        window-rule = {
          geometry-corner-radius = 12;
          clip-to-geometry = true;
        };
      }
    ];
  };
}
