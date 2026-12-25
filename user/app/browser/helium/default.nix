{
  lib,
  pkgs,
  userSettings,
  ...
}:
lib.mkIf (builtins.elem "helium" userSettings.enableBrowsers) {
  programs.chromium = {
    package = pkgs.helium;
    enable = true;
    commandLineArgs = [
      "--enable-features=AcceleratedVideoDecodeLinuxGL,AcceleratedVideoDecodeLinuxZeroCopyGL,AcceleratedVideoEncoder,TouchpadOverscrollHistoryNavigation,WaylandWindowDecorations"
      "--ozone-platform=wayland"
    ];
  };
}
