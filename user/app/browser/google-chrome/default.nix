{
  lib,
  pkgs,
  userSettings,
  ...
}:
lib.mkIf (builtins.elem "google-chrome" userSettings.enableBrowsers) {
  programs.chromium = {
    package = pkgs.google-chrome;
    enable = true;
    commandLineArgs = [
      "--enable-features=AcceleratedVideoDecodeLinuxGL,AcceleratedVideoDecodeLinuxZeroCopyGL,AcceleratedVideoEncoder,TouchpadOverscrollHistoryNavigation,WaylandWindowDecorations"
      "--ozone-platform=wayland"
    ];
  };
}
