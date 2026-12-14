{ inputs, ... }:
{
  home-manager = {
    extraSpecialArgs = { inherit inputs; };
    sharedModules = [
      inputs.noctalia.homeModules.default
      inputs.umbriel.homeModules.default
    ];
    useGlobalPkgs = true;
    users = {
      ilham = import ../../home-manager;
    };
    useUserPackages = true;
  };
}
