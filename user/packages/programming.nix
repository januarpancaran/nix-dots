{
  lib,
  pkgs,
  systemSettings,
  userSettings,
  ...
}:
let
  # Expose nix-ld's library path as LD_LIBRARY_PATH for interpreters that
  # load native extensions installed outside of Nix.
  withNixLd =
    name: package: executable:
    pkgs.writeShellScriptBin name ''
      export LD_LIBRARY_PATH="$NIX_LD_LIBRARY_PATH"
      exec -a "$0" ${package}/bin/${executable} "$@"
    '';

  bun = withNixLd "bun" pkgs.bun "bun";
  cargo = withNixLd "cargo" pkgs.cargo "cargo";
  dotnet = withNixLd "dotnet" pkgs.dotnet-sdk_10 "dotnet";
  go = withNixLd "go" pkgs.go "go";
  java = withNixLd "java" pkgs.jetbrains.jdk "java";
  javac = withNixLd "javac" pkgs.jetbrains.jdk "javac";
  jar = withNixLd "jar" pkgs.jetbrains.jdk "jar";
  node = withNixLd "node" pkgs.nodejs "node";
  npm = withNixLd "npm" pkgs.nodejs "npm";
  npx = withNixLd "npx" pkgs.nodejs "npx";
  php = withNixLd "php" pkgs.php "php";
  python = withNixLd "python" pkgs.python3 "python";
  python3 = withNixLd "python3" pkgs.python3 "python3";
  ruby = withNixLd "ruby" pkgs.ruby_4_0 "ruby";
  gem = withNixLd "gem" pkgs.ruby_4_0 "gem";
  rustc = withNixLd "rustc" pkgs.rustc "rustc";
in
{
  home.packages = lib.optionals userSettings.enableProgrammingPkgs (
    with pkgs;
    [
      bun
      cargo
      devenv
      dotnet
      gcc
      github-cli
      gmp
      gnumake
      go
      antigravity-cli
      java
      javac
      jar
      kiro-cli
      kotlin
      libyaml
      lua
      ngrok
      nil
      nixd
      nssTools
      node
      npm
      npx
      openssl
      php
      php84Packages.composer
      pkg-config
      python
      python3
      powershell
      ruby
      gem
      rustc
      spring-boot-cli
      uv
      zig
      zlib
    ]
    ++ lib.optionals (userSettings.enableProgrammingPkgs or false) [
      dbeaver-bin
      jetbrains.idea
    ]
    ++ lib.optionals (systemSettings.enableAndroidDev or false) [
      android-studio
      flutter
    ]
  );
}
