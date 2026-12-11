{ lib, ... }:
{
  services.fstrim.enable = true;
  services.lvm.enable = lib.mkForce false;
  services.udisks2.enable = true;
}
