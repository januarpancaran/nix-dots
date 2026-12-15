{ ... }:
{
  imports = [
    ./appearance.nix
    ./autostart.nix
    ./binds.nix
    ./env.nix
    ./inputs.nix
    ./outputs.nix
    ./rules.nix
  ];

  wayland.windowManager.niri.settings = {
    hotkey-overlay.skip-at-startup = { };
    prefer-no-csd = { };
    screenshot-path = "~/Pictures/Screenshots/Screenshot_%Y%m%d_%H%M%S.png";
  };
}
