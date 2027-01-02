{
  lib,
  pkgs,
  systemSettings,
  userSettings,
  ...
}:
lib.mkIf systemSettings.enableContainers {
  environment.systemPackages = with pkgs; [
    dive
    podman-tui
    podman-compose
  ];

  users.users.${userSettings.username}.extraGroups = [ "podman" ];

  virtualisation = {
    containers = {
      enable = true;
      registries.settings = {
        unqualified-search-registries = [ "docker.io" ];
      };
    };

    podman = {
      enable = true;
      dockerCompat = true;
      defaultNetwork.settings.dns_enabled = true;
    };
  };
}
