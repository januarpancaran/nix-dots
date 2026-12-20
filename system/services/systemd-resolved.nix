{
  services.resolved = {
    enable = true;
    settings = {
      Resolve = {
        DNS = [
          "1.1.1.1#one.one.one.one"
          "1.0.0.1#one.one.one.one"
        ];
        FallbackDNS = [ ];
        Domains = "~.";
        DNSOverTLS = "yes";
      };
    };
  };
}
