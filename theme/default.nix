{
  config,
  pkgs,
  inputs,
  ...
}:
let
  qt6ct-kde = pkgs.qt6Packages.qt6ct.overrideAttrs (old: {
    pname = "qt6ct-kde";
    patches = (old.patches or [ ]) ++ [ inputs.qt6ct-kde-patch ];
    buildInputs =
      (old.buildInputs or [ ])
      ++ (with pkgs.kdePackages; [
        kconfig
        kcolorscheme
        kiconthemes
        qtdeclarative
      ]);
  });
in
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
      package = pkgs.colloid-icon-theme.override {
        schemeVariants = [ "catppuccin" ];
        colorVariants = [ "pink" ];
      };
      name = "Colloid-Pink-Catppuccin-Dark";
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
      package = qt6ct-kde;
      name = "qt6ct";
    };
  };

  dconf.settings = {
    "org/gnome/desktop/interface" = {
      color-scheme = "prefer-dark";
    };
  };
}
