{ config, ... }:
let
  prefix = "${config.xdg.dataHome}/npm";
in
{
  home.sessionVariables.NPM_CONFIG_PREFIX = prefix;
  home.sessionPath = [ "${prefix}/bin" ];
}
