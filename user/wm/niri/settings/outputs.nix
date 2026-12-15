{ ... }:
{
  wayland.windowManager.niri.settings = {
    _children = [
      {
        output = {
          _args = [ "eDP-1" ];
          scale = 1.25;
          transform = "normal";
        };
      }
    ];
  };
}
