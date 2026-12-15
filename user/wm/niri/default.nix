{ pkgs, ... }:
{
  imports = [
    ./settings
  ];

  home.packages = with pkgs; [
    pavucontrol
    wl-mirror
    xdg-desktop-portal-gnome
    xdg-desktop-portal-gtk
    xwayland-satellite
  ];

  wayland.windowManager.niri = {
    enable = true;
    extraConfig = ''
      include optional=true "noctalia.kdl"
    '';
  };
}
