{
  config,
  pkgs,
  ...
}:
{
  boot = {
    kernelPackages = pkgs.linuxPackages_latest;
    kernelParams = [
      "quiet"
      "splash"
      "acpi_backlight=native"
      "i915.force_probe=46a6"
      "lsm=landlock,lockdown,yama,integrity,apparmor,bpf"
    ];

    initrd.kernelModules = [
      "i915"
      "nvidia"
      "nvidia_modeset"
      "nvidia_uvm"
      "nvidia_drm"
    ];

    extraModprobeConfig = ''
      options snd slots=snd-hda-intel
    '';

    extraModulePackages = [ config.boot.kernelPackages.nvidiaPackages.latest ];
  };
}
