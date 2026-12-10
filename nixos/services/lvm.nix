{ lib, ... }: {
  services.lvm.enable = lib.mkForce false;
}
