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
      package = pkgs.colloid-icon-theme;
      name = "Colloid-Dark";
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

  # Catppuccin
  catppuccin =
    let
      default = {
        enable = true;
        flavor = "mocha";
      };
    in
    {
      enable = true;
      # Disable all supported programs by default and only apply to specified packages
      autoEnable = false;

      bat = default;

      fzf = default;

      tmux = default // {
        extraConfig = ''
          set -g @catppuccin_window_status_style "rounded"
          set -g status-right "#{E:@catppuccin_status_application}"
          set -ag status-right "#{E:@catppuccin_status_session}"
        '';
      };
    };
}
