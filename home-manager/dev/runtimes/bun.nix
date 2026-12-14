{
  programs.bun = {
    enable = false;
    settings = {
      install.cache = {
        disable = false;
        disableManifest = false;
      };
      telemetry = false;
    };
  };
}
