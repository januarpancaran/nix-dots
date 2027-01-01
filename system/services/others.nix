{ lib, ... }:
{
  services = {
    envfs.enable = true;
    gnome.gnome-keyring.enable = lib.mkForce false;
    gnome.gcr-ssh-agent.enable = lib.mkForce true;
    gvfs.enable = true;
    libinput.enable = true;
    oo7.enable = true;
    openssh.enable = true;
    printing.enable = true;
  };
}
