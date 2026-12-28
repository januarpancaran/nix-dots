{ pkgs, ... }:
{
  imports = [
    ./settings
    ./plugins
  ];

  programs.noctalia = {
    enable = true;
  };
}
