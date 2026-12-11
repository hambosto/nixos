{ inputs, ... }:
{
  imports = [
    inputs.disko.nixosModules.default
    inputs.home-manager.nixosModules.default
    inputs.stylix.nixosModules.default
    inputs.umbriel.nixosModules.default
    ./boot
    ./desktop
    ./hardware
    ./networking
    ./nix
    ./programs
    ./security
    ./storage
    ./system
  ];
}
