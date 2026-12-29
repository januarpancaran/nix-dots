{ lib, systemSettings, ... }:
lib.mkIf systemSettings.enableSystemdResolved {
  networking.nameservers = [
    "1.1.1.1#one.one.one.one"
    "1.0.0.1#one.one.one.one"
    "2606:4700:4700::1111#one.one.one.one"
    "2606:4700:4700::1001#one.one.one.one"
  ];

  services.resolved = {
    enable = true;
    settings = {
      Resolve = {
        FallbackDNS = [
          "1.1.1.1#one.one.one.one"
          "1.0.0.1#one.one.one.one"
          "2606:4700:4700::1111#one.one.one.one"
          "2606:4700:4700::1001#one.one.one.one"
        ];
        Domains = [ "~." ];
        DNSOverTLS = "yes";
      };
    };
  };

  programs.captive-browser = {
    enable = true;
    interface = "wlp0s20f3";
  };
}
