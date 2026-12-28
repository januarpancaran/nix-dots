{ userSettings, ... }:
{
  services = {
    getty.autologinUser = userSettings.username;
    gnome.gnome-keyring.enable = true;
    gvfs.enable = true;
    libinput.enable = true;
    openssh.enable = true;
    printing.enable = true;
  };
}
