{ pkgs, lib, ... }:
{
  services.oo7.enable = true;
  services.gnome.gnome-keyring.enable = lib.mkForce false;

  services.gnome.gcr-ssh-agent.enable = true;
  programs.ssh.startAgent = false;

  services.dbus.packages = [ pkgs.gcr_3 ];
}
