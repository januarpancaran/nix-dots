{ ... }:
{
  wayland.windowManager.niri.settings = {
    _children = [
      {
        spawn-at-startup = [
          "fcitx5"
          "-d"
          "-r"
        ];
      }
      { spawn-at-startup = [ "noctalia" ]; }
    ];
  };
}
