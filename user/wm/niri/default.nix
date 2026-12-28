{ pkgs, ... }:
{
  imports = [
    ./settings
  ];

  home.packages = with pkgs; [
    pavucontrol
    wl-mirror
    xwayland-satellite
  ];

  wayland.windowManager.niri = {
    enable = true;
    extraConfig = ''
      include optional=true "noctalia.kdl"
    '';
  };
}
