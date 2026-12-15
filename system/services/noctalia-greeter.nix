{ pkgs, userSettings, ... }:
{
  services.displayManager.noctalia-greeter = {
    enable = true;
    settings = {
      appearance = {
        theme_mode = "dark";
        scheme = "Rosé Pine";
      };
      session = {
        default = "Niri";
      };
      user = {
        default = userSettings.username;
      };
      output = {
        scale = 1.25;
        use_synced_settings = false;
      };
      cursor = {
        theme = "Elaina";
        size = 32;
        path = pkgs.callPackage ../../lib/elainaCursorTheme.nix { };
      };
      keyboard = {
        layout = "us";
        numlock = false;
      };
      idle = {
        timeout = 300;
      };
    };
  };
}
