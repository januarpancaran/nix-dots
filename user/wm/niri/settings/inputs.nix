{ ... }:
{
  wayland.windowManager.niri.settings = {
    input = {
      keyboard.xkb = {
        layout = "us,";
        options = "ctrl:nocaps";
      };

      touchpad = {
        tap = { };
        natural-scroll = { };
      };

      mouse = { };
      trackpoint = { };
    };

    cursor = {
      xcursor-theme = "Elaina";
      xcursor-size = 24;
    };
  };
}
