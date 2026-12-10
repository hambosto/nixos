{
  boot = {
    bcache.enable = false;
    enableContainers = false;
    loader.efi.canTouchEfiVariables = true;
    tmp.cleanOnBoot = true;
  };
}
