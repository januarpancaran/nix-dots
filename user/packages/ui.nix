{
  lib,
  pkgs,
  userSettings,
  ...
}:
{
  home.packages =
    with pkgs;
    [
      blanket
      brightnessctl
      foliate
      gnome-control-center
      gnome-solanum
      loupe
      nautilus
      obs-studio
      papers
      spotify
      telegram-desktop
      vesktop
      zoom-us
      zotero
    ]
    ++ lib.optionals userSettings.enableProgrammingPkgs [
      dbeaver-bin
      jetbrains.idea
    ];
}
