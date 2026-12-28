{ systemSettings, ... }:
{
  services.resolved = {
    enable = systemSettings.enableSystemdResolved;
    settings = {
      Resolve = {
        DNS = [
          "1.1.1.1#one.one.one.one"
          "1.0.0.1#one.one.one.one"
        ];
        FallbackDNS = [ ];
        Domains = [ "~." ];
	DNSSEC = true;
        DNSOverTLS = "yes";
      };
    };
  };
}
