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

  # A complete JDK directory for IDEs, with `java` wrapped for nix-ld.
  jdkWithNixLd = pkgs.symlinkJoin {
    name = "openjdk25-nix-ld";
    paths = [ pkgs.openjdk25.home ];
    nativeBuildInputs = [ pkgs.makeWrapper ];
    postBuild = ''
      wrapProgram $out/bin/java \
        --run 'export LD_LIBRARY_PATH="$NIX_LD_LIBRARY_PATH"'
    '';
  };

  bun = withNixLd "bun" pkgs.bun "bun";
  cargo = withNixLd "cargo" pkgs.cargo "cargo";
  dotnet = withNixLd "dotnet" pkgs.dotnet-sdk_10 "dotnet";
  go = withNixLd "go" pkgs.go "go";
  java = withNixLd "java" pkgs.openjdk25 "java";
  javac = withNixLd "javac" pkgs.openjdk25 "javac";
  jar = withNixLd "jar" pkgs.openjdk25 "jar";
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
  # Stable JDK path that IntelliJ detects automatically.
  home.file.".jdks/openjdk25" = lib.mkIf userSettings.enableProgrammingPkgs {
    source = jdkWithNixLd;
  };

  home.packages = lib.optionals userSettings.enableProgrammingPkgs (
    with pkgs;
    [
      antigravity-cli
      bun
      cargo
      devenv
      dotnet
      gcc
      gem
      github-cli
      gmp
      gnumake
      go
      jar
      java
      javac
      kiro-cli
      libyaml
      lua
      ngrok
      nil
      nixd
      node
      npm
      npx
      nssTools
      openssl
      php
      php85Packages.composer
      pkg-config
      powershell
      python
      python3
      ruby
      rustc
      uv
      zig
      zlib
    ]
    ++ lib.optionals (systemSettings.enableAndroidDev or false) [
      android-studio
      flutter
    ]
  );
}
