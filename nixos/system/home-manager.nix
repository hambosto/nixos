{ inputs, ... }:
{
  home-manager = {
    extraSpecialArgs = { inherit inputs; };
    sharedModules = [
      inputs.noctalia.homeModules.default
      inputs.umbriel.homeModules.default
    ];
    useGlobalPkgs = true;
    useUserPackages = true;
    users = {
      ilham = import ../../home-manager;
    };
  };
}
