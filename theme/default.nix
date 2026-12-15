{ config, pkgs, ... }:
{
  home.pointerCursor = {
    enable = true;
    package = pkgs.callPackage ../lib/elainaCursorTheme.nix { };
    name = "Elaina";
    size = 32;
    gtk.enable = true;
    x11.enable = true;
  };

  gtk = {
    enable = true;

    theme = {
      package = pkgs.adw-gtk3;
      name = "adw-gtk3";
    };

    gtk4 = {
      theme = config.gtk.theme;
      extraCss = ''
        @import url("noctalia.css");
      '';
    };

    iconTheme = {
      package = pkgs.tela-circle-icon-theme.override { colorVariants = [ "nord" ]; };
      name = "Tela-circle-nord-dark";
    };

    cursorTheme = {
      package = pkgs.callPackage ../lib/elainaCursorTheme.nix { };
      name = "Elaina";
      size = 32;
    };

    gtk3.extraConfig.gtk-application-prefer-dark-theme = 1;
    gtk4.extraConfig.gtk-application-prefer-dark-theme = 1;
  };

  qt = {
    enable = true;

    platformTheme = {
      package = pkgs.qt6Packages.qt6ct;
      name = "qt6ct";
    };
  };

  dconf.settings = {
    "org/gnome/desktop/interface" = {
      color-scheme = "prefer-dark";
    };
  };
}
