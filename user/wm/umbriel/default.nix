{ pkgs, ... }:
{
  imports = [
    ./settings
  ];

  home.packages = with pkgs; [
    pavucontrol
    wl-mirror
  ];

  programs.umbriel.enable = true;
}
