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
      discord
      foliate
      gnome-control-center
      gnome-solanum
      loupe
      nautilus
      obs-studio
      papers
      spotify
      telegram-desktop
      zoom-us
      zotero
    ]
    ++ lib.optionals userSettings.enableProgrammingPkgs [
      dbeaver-bin
      jetbrains.idea
    ];
}
