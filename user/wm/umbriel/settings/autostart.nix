{ ... }:
{
  programs.umbriel.settings = {
    general.autostart = [
      "fcitx5 -d -r"
      "noctalia"
      "gsettings set org.gnome.desktop.interface gtk-theme adw-gtk3"
      "gsettings set org.gnome.desktop.wm.preferences theme adw-gtk3"
      "gsettings set org.gnome.desktop.interface icon-theme Tela-circle-nord-dark"
      "gsettings set org.gnome.desktop.interface cursor-theme Elaina"
      "gsettings set org.gnome.desktop.interface color-scheme prefer-dark"
    ];
  };
}
