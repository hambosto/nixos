{ config, lib, ... }: {

  programs.umbriel.enable = true;

  xdg.portal = {
    enable = lib.mkForce true;
    configPackages = lib.mkForce [ config.programs.umbriel.portalPackage ];
    extraPortals = lib.mkForce [ config.programs.umbriel.portalPackage ];
  };
}
