{
  lib,
  pkgs,
  userSettings,
  ...
}:
lib.mkIf (builtins.elem "brave-origin" userSettings.enableBrowsers) {
  programs.chromium = {
    package = pkgs.brave-origin;
    enable = true;
    commandLineArgs = [
      "--enable-features=AcceleratedVideoDecodeLinuxGL,AcceleratedVideoDecodeLinuxZeroCopyGL,AcceleratedVideoEncoder,TouchpadOverscrollHistoryNavigation,WaylandWindowDecorations"
      "--ozone-platform=wayland"
    ];
  };
}
