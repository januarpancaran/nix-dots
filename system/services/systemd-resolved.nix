{
  services.resolved = {
    enable = true;
    settings = {
      Resolve = {
        DNS = [
          "1.1.1.1"
          "1.0.0.1"
        ];
        FallbackDNS = [ ];
        Domains = "~.";
        DNSSEC = "allow-downgrade";
        DNSOverTLS = "opportunistic";
      };
    };
  };
}
