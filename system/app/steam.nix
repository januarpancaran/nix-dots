{
  lib,
  pkgs,
  systemSettings,
  ...
}:
lib.mkIf systemSettings.enableSteam {
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
    gamescopeSession.enable = true;
  };

  programs.gamescope.enable = true;

  programs.gamemode = {
    enable = true;
    enableRenice = true;
    settings = {
      general = {
        renice = 10;
        ioprio = 0;
        desiredgov = "performance";
        softrealtime = true;
        inhibit_screensaver = 1;
      };

      cpu = {
        igpu_desiredgov = "powersave";
        igpu_power_threshold = 0.3;
      };
    };
  };

  environment.systemPackages = with pkgs; [
    mangohud
    protontricks
    protonplus
  ];
}
