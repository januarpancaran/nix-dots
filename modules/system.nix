[
  {
    path = ../system/app/android.nix;
    profiles = [ "laptop" ];
  }
  {
    path = ../system/app/appimage.nix;
    profiles = [ "laptop" ];
  }
  {
    path = ../system/app/gaming.nix;
    profiles = [ "laptop" ];
  }
  {
    path = ../system/app/nh.nix;
    profiles = [
      "laptop"
      "wsl"
    ];
  }
  {
    path = ../system/app/nix-ld.nix;
    profiles = [
      "laptop"
      "wsl"
    ];
  }
  {
    path = ../system/boot/bootloader.nix;
    profiles = [ "laptop" ];
  }
  {
    path = ../system/boot/kernel.nix;
    profiles = [ "laptop" ];
  }
  {
    path = ../system/env;
    profiles = [ "laptop" ];
  }
  {
    path = ../system/fonts;
    profiles = [
      "laptop"
      "wsl"
    ];
  }
  {
    path = ../system/hardware-configuration.nix;
    profiles = [ "laptop" ];
  }
  {
    path = ../system/hardware/bluetooth.nix;
    profiles = [ "laptop" ];
  }
  {
    path = ../system/hardware/intel.nix;
    profiles = [ "laptop" ];
  }
  {
    path = ../system/hardware/nvidia.nix;
    profiles = [ "laptop" ];
  }
  {
    path = ../system/inputs/fcitx5.nix;
    profiles = [ "laptop" ];
  }
  {
    path = ../system/security;
    profiles = [ "laptop" ];
  }
  {
    path = ../system/security/aspnet-devcert.nix;
    profiles = [ "wsl" ];
  }
  {
    path = ../system/services/btrfs-scrub.nix;
    profiles = [ "laptop" ];
  }
  {
    path = ../system/services/dbus.nix;
    profiles = [
      "laptop"
      "wsl"
    ];
  }
  {
    path = ../system/services/flatpak.nix;
    profiles = [ "laptop" ];
  }
  {
    path = ../system/services/gdm.nix;
    profiles = [ "personal" ];
  }
  {
    path = ../system/services/gnome.nix;
    profiles = [ "personal" ];
  }
  {
    path = ../system/services/gnome-keyring.nix;
    profiles = [ "laptop" ];
  }
  {
    path = ../system/services/mysql.nix;
    profiles = [
      "laptop"
      "wsl"
    ];
  }
  {
    path = ../system/services/noctalia-greeter.nix;
    profiles = [ "laptop" ];
  }
  {
    path = ../system/services/others.nix;
    profiles = [
      "laptop"
      "wsl"
    ];
  }
  {
    path = ../system/services/pipewire.nix;
    profiles = [ "laptop" ];
  }
  {
    path = ../system/services/podman.nix;
    profiles = [
      "laptop"
      "wsl"
    ];
  }
  {
    path = ../system/services/postgresql.nix;
    profiles = [
      "laptop"
      "wsl"
    ];
  }
  {
    path = ../system/services/tlp.nix;
    profiles = [ "laptop" ];
  }
  {
    path = ../system/services/systemd-resolved.nix;
    profiles = [ "laptop" ];
  }
  {
    path = ../system/services/vm.nix;
    profiles = [ "laptop" ];
  }
  {
    path = ../system/services/warp.nix;
    profiles = [ "laptop" ];
  }
  {
    path = ../system/services/xdg-portal.nix;
    profiles = [ "laptop" ];
  }
  {
    path = ../system/services/xdg-mime.nix;
    profiles = [ "laptop" ];
  }
]
