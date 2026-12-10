{
  system.stateVersion = "24.11";
  system.etc.overlay.enable = true;
  system.etc.overlay.mutable = false;
  system.tools = {
    nixos-install.enable = false;
    nixos-enter.enable = false;
    nixos-build-vms.enable = false;
    nixos-generate-config.enable = false;
    nixos-option.enable = false;
  };
}
