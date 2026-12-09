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
  xdg.configFile = builtins.listToAttrs (
    map  (
      p: lib.nameValuePair "heroic/tools/proton/${lib.getName p}" { source = p.steamcompattool; }
    ) protons
  );
}
