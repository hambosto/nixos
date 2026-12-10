{
  boot = {
    bcache.enable = false;
    enableContainers = false;
    kexec.enable = false;
    loader.efi.canTouchEfiVariables = true;
    tmp.cleanOnBoot = true;
  };
}
