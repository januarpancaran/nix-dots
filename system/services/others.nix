{ lib, ... }:
{
  services = {
    envfs.enable = true;
    gvfs.enable = true;
    libinput.enable = true;
    openssh.enable = true;
    printing.enable = true;
  };
}
