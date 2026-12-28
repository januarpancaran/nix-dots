{ systemSettings, ... }: {
  services.cloudflare-warp = {
    enable = !systemSettings.enableSystemdResolved;
    openFirewall = true;
  };
}
