{ lib, systemSettings, ... }:
lib.mkIf systemSettings.enableGaming {
  xdg.configFile."dxvk/endfield.conf".text = ''
    dxgi.customDeviceDesc = "NVIDIA GeForce RTX 3060"
  '';
}
