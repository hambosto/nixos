{ config, lib, ... }: {

  programs.umbriel.enable = true;

  xdg.portal = {
    configPackages = lib.mkForce [ config.programs.umbriel.portalPackage ];
    enable = lib.mkForce true;
    extraPortals = lib.mkForce [ config.programs.umbriel.portalPackage ];
  };
}
