{
  systemd.coredump = {
    enable = false;
    settings = {
      Coredump = {
        ProcessSizeMax = 0;
        Storage = "none";
      };
    };
  };

  systemd.settings.Manager = {
    DefaultIOAccounting = false;
    DefaultIPAccounting = false;
  };
}
