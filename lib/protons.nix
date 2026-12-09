/**
  * lib/protons.nix
  *
  * Single source of truth for the Proton builds shared by Steam (system)
  * and Heroic (user).  Takes a package set and returns a list of packages
  * that provide a `steamcompattool` output.
  *
  *   system/app/gaming.nix     -> programs.steam.extraCompatPackages
  *   user/app/heroic/default.nix -> ~/.config/heroic/tools/proton/*
  *
  * Add or remove a Proton here and both pick it up on the next rebuild.
*/
pkgs: with pkgs; [
  dwproton-bin
  proton-cachyos-bin
  proton-ge-bin
]
