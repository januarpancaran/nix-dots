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

  programs.umbriel.enable = true;
}
