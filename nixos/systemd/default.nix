{
  imports = [
    ./coredump.nix
    ./network.nix
    ./oomd.nix
  ];

  systemd.settings.Manager = {
    DefaultIOAccounting = false;
    DefaultIPAccounting = false;
  };

  powerManagement.enable = false;
}
