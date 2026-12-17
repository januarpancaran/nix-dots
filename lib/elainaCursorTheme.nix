/**
  * lib/elainaCursorTheme.nix
  *
  * Standalone Elaina cursor theme package
  *
  * Usage:
  *   let elainaCursorTheme = pkgs.callPackage ../lib/elainaCursorTheme.nix {};
  *   in { home.pointerCursor.package = elainaCursorTheme; }
  *
  * Or import directly:
  *   home.pointerCursor.package = import ../lib/elainaCursorTheme.nix { inherit pkgs; };
*/
{ stdenvNoCC }:

stdenvNoCC.mkDerivation {
  pname = "elainaCursorTheme";
  version = "1.0";
  src = ../theme/cursors/elaina;
  dontBuild = true;
  installPhase = ''
    install -dm755 $out/share/icons/Elaina
    cp -r ./* $out/share/icons/Elaina/
  '';
  meta = {
    description = "Elaina cursor theme by 乱涂乱画ben";
    homepage = "https://vgen.co/ben404yg";
  };
}
