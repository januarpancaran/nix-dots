{
  lib,
  pkgs,
  systemSettings,
  ...
}:
let
  protons = import ../../../lib/protons.nix pkgs;
in
lib.mkIf systemSettings.enableGaming {
  # Heroic scans this directory for Proton versions.
  home.file = builtins.listToAttrs (
    map (p: {
      name = ".config/heroic/tools/proton/${p.name}";
      value.source = p.steamcompattool;
    }) protons
  );
}
