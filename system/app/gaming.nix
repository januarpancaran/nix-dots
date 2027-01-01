{
  lib,
  pkgs,
  systemSettings,
  userSettings,
  ...
}:
lib.mkIf systemSettings.enableGaming {
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
    protontricks.enable = true;
    extraCompatPackages = with pkgs; [
      dwproton-bin
      proton-ge-bin
    ];
  };

  programs.gamescope.enable = true;

  services.falcond = {
    enable = true;
    settings = {
      enable_performance_mode = true;
      scx_sched = "none";
      scx_sched_props = "default";
      vcache_mode = "none";
      system_processes = [ ];
      profile_mode = "none";
      poll_interval_ms = 9000;
    };
  };

  users.users.${userSettings.username}.extraGroups = [ "falcond" ];

  environment.systemPackages = with pkgs; [
    mangohud
  ];
}
