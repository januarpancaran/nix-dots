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
      {
        window-rule = {
          match._props.app-id = "^steam_app_.*$";
          offscreen-fps = 30;
        };
      }
    ];
  };
}
