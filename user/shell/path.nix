{ config, ... }:
let
  home = config.home.homeDirectory;
  gemHome = "${config.xdg.dataHome}/gem";
in
{
  home.sessionVariables.GEM_HOME = gemHome;
  home.sessionVariables.SSL_CERT_DIR = "${config.home.homeDirectory}/.aspnet/dev-certs/trust:/etc/ssl/certs";

  home.sessionPath = [
    "${home}/.dotnet/tools"
    "${home}/go/bin"
    "${gemHome}/bin"
    "${home}/.cargo/bin"
  ];
}
