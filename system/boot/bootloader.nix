{
  lib,
  systemSettings,
  ...
}:
{
  boot = {
    loader = {
      efi = {
        canTouchEfiVariables = lib.mkDefault true;
        efiSysMountPoint = systemSettings.bootloaderEfiMountPoint;
      };

      grub = {
        enable = lib.mkDefault (systemSettings.bootloader == "grub");
        devices = systemSettings.bootloaderDevice;
        efiSupport = true;
        useOSProber = true;
        configurationLimit = 10;
      };

      systemd-boot.enable = lib.mkDefault (systemSettings.bootloader == "systemd-boot");

      limine = {
        enable = lib.mkDefault (systemSettings.bootloader == "limine");
        enableEditor = false;
        enableNg = true;
        efiSupport = true;
        maxGenerations = 5;
        secureBoot.enable = true;
      };

      timeout = 5;
    };

    plymouth.enable = lib.mkDefault true;
  };
}
