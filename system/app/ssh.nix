{ lib, ... }:
{
  programs.ssh = {
    startAgent = lib.mkForce true;
    extraConfig = ''
      AddKeysToAgent yes
    '';
  };

  services = {
    gnome.gcr-ssh-agent.enable = lib.mkForce false;
    openssh.enable = true;
  };
}
