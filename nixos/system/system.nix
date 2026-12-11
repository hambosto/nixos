{
  system.etc.overlay.enable = true;
  system.etc.overlay.mutable = false;
  system.stateVersion = "24.11";
  system.tools = {
    nixos-build-vms.enable = false;
    nixos-enter.enable = false;
    nixos-generate-config.enable = false;
    nixos-install.enable = false;
    nixos-option.enable = false;
  };
}
