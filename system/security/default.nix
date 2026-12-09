{ pkgs, ... }:
{
  imports = [
    ./aspnet-devcert.nix
  ];

  security.sudo-rs.enable = true;
}
