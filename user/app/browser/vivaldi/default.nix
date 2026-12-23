{
  lib,
  pkgs,
  userSettings,
  ...
}:
lib.mkIf (builtins.elem "vivaldi" userSettings.enableBrowsers) {
  programs.chromium = {
    package = pkgs.vivaldi.override {
      proprietaryCodecs = true;
      enableWidevine = true;
    };
    enable = true;
    commandLineArgs = [
      "--enable-features=AcceleratedVideoDecodeLinuxGL,AcceleratedVideoDecodeLinuxZeroCopyGL,AcceleratedVideoEncoder,TouchpadOverscrollHistoryNavigation,WaylandWindowDecorations"
      "--ozone-platform=wayland"
    ];
  };
}
