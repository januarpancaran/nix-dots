{
  lib,
  pkgs,
  systemSettings,
  userSettings,
  ...
}:
lib.mkIf systemSettings.enableVM {
  virtualisation = {
    libvirtd = {
      enable = true;

      qemu = {
        swtpm.enable = true;
        vhostUserPackages = [ pkgs.virtiofsd ];
      };
    };

    spiceUSBRedirection.enable = true;
  };

  programs.virt-manager.enable = true;

  users.users.${userSettings.username}.extraGroups = [ "libvirtd" ];

  # Disable copy-on-write for newly created disk images (Btrfs)
  systemd.tmpfiles.rules = [ "h /var/lib/libvirt/images - - - - +C" ];
}
